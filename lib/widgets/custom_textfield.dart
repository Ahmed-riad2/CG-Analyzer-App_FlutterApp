import 'package:flutter/material.dart';
import '../utils/theme.dart';

class NeumorphicInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String userName;
  final String infoText;
  final String unit; // NEW: We added a unit parameter!

  const NeumorphicInput({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.userName,
    required this.infoText,
    required this.unit, // NEW: Requires the unit when building the box
  });

  @override
  State<NeumorphicInput> createState() => _NeumorphicInputState();
}

class _NeumorphicInputState extends State<NeumorphicInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _showInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.info_outline, color: AppTheme.primaryColor),
            const SizedBox(width: 10),
            Text(widget.label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          "Hi ${widget.userName},\n\n${widget.infoText}",
          style: const TextStyle(fontSize: 16, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Got it!", style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Row(
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: _isFocused ? 15 : 13,
                    color: _isFocused ? AppTheme.primaryColor : Colors.grey.shade600,
                    letterSpacing: 0.5,
                  ),
                  child: Text(widget.label),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => _showInfo(context),
                  child: Icon(
                    Icons.info_outline, 
                    size: 18, 
                    color: _isFocused ? AppTheme.primaryColor.withOpacity(0.6) : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: _isFocused
                    ? [
                        const BoxShadow(color: Colors.white, offset: Offset(-2, -2), blurRadius: 5),
                        const BoxShadow(color: Colors.black12, offset: Offset(2, 2), blurRadius: 5),
                        BoxShadow(color: AppTheme.primaryColor.withOpacity(0.15), offset: const Offset(0, 0), blurRadius: 10, spreadRadius: 1),
                      ]
                    : const [
                        BoxShadow(color: Colors.white, offset: Offset(-5, -5), blurRadius: 8),
                        BoxShadow(color: Colors.black12, offset: Offset(5, 5), blurRadius: 8),
                      ],
              ),
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center, 
                style: TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.w600,
                  color: _isFocused ? AppTheme.primaryColor : Colors.black87,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: const TextStyle(color: Colors.black26, fontSize: 12),
                  // NEW: Adds the unit to the right side of the input box!
                  suffixText: widget.unit, 
                  suffixStyle: TextStyle(
                    color: _isFocused ? AppTheme.primaryColor : Colors.grey.shade400,
                    fontWeight: FontWeight.bold,
                  ),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.only(left: 20, right: 15, top: 10, bottom: 10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}