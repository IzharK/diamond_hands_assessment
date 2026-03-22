import 'package:flutter/material.dart';

import '../../domain/entities/stock.dart';

class EditWatchlistPage extends StatefulWidget {
  const EditWatchlistPage({
    super.key,
    required this.watchlistName,
    required this.initialStocks,
  });

  final String watchlistName;
  final List<Stock> initialStocks;

  @override
  State<EditWatchlistPage> createState() => _EditWatchlistPageState();
}

class _EditWatchlistPageState extends State<EditWatchlistPage> {
  late List<Stock> _stocks;
  late TextEditingController _nameController;
  bool _isEditingName = false;
  final FocusNode _nameFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _stocks = List<Stock>.from(widget.initialStocks);
    _nameController = TextEditingController(text: widget.watchlistName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocus.dispose();
    super.dispose();
  }

  void _deleteStock(int index) {
    setState(() => _stocks.removeAt(index));
  }

  void _saveAndPop() {
    Navigator.of(context).pop(_stocks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111111)),
          onPressed: () => Navigator.of(context).pop(null),
        ),
        title: Text(
          'Edit ${widget.watchlistName}',
          style: const TextStyle(
            color: Color(0xFF111111),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: _isEditingName
                        ? TextField(
                            controller: _nameController,
                            focusNode: _nameFocus,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111111),
                            ),
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                            ),
                            onSubmitted: (_) =>
                                setState(() => _isEditingName = false),
                          )
                        : Text(
                            _nameController.text,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111111),
                            ),
                          ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Color(0xFF666666),
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() => _isEditingName = true);
                      Future.delayed(
                        const Duration(milliseconds: 50),
                        () => _nameFocus.requestFocus(),
                      );
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1, color: Color(0xFFEEEEEE)),

            Expanded(
              child: ReorderableListView.builder(
                itemCount: _stocks.length,
                padding: const EdgeInsets.only(bottom: 16),
                proxyDecorator: (child, index, animation) {
                  return Material(
                    elevation: 4,
                    color: Colors.white,
                    shadowColor: Colors.black26,
                    child: child,
                  );
                },
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) newIndex--;
                    final item = _stocks.removeAt(oldIndex);
                    _stocks.insert(newIndex, item);
                  });
                },
                itemBuilder: (context, index) {
                  final stock = _stocks[index];
                  return _EditStockRow(
                    key: ValueKey(stock.symbol + index.toString()),
                    stock: stock,
                    index: index,
                    onDelete: () => _deleteStock(index),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                children: [

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {}, 
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFCCCCCC)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Edit other watchlists',
                        style: TextStyle(
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _saveAndPop,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF111111),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Save Watchlist',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditStockRow extends StatelessWidget {
  const _EditStockRow({
    super.key,
    required this.stock,
    required this.index,
    required this.onDelete,
  });

  final Stock stock;
  final int index;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [

                ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: Icon(
                      Icons.drag_handle_rounded,
                      color: Color(0xFFAAAAAA),
                      size: 22,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    stock.symbol,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF555555),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: onDelete,
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFF333333),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
        ],
      ),
    );
  }
}
