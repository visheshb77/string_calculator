class StringCalculator {
  static int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',';
    String numbersToProcess = numbers;

    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      if (delimiterEndIndex == -1) {
        throw const FormatException('Invalid custom delimiter format');
      }

      final delimiterSection = numbers.substring(2, delimiterEndIndex);
      
      if (delimiterSection.length == 1) {
        delimiter = delimiterSection;
      } 

      else if (delimiterSection.startsWith('[') && delimiterSection.endsWith(']')) {

        final delimiterPattern = RegExp(r'\[([^\[\]]+)\]');
        final matches = delimiterPattern.allMatches(delimiterSection);
        
        if (matches.isEmpty) {
          throw const FormatException('Invalid custom delimiter format');
        }

        delimiter = matches.first.group(1)!;
      } 
      else {
        throw const FormatException('Invalid custom delimiter format');
      }
      
      numbersToProcess = numbers.substring(delimiterEndIndex + 1);
    }


    numbersToProcess = numbersToProcess.replaceAll('\n', delimiter);


    final numberList = numbersToProcess.split(delimiter);
    

    final negativeNumbers = numberList.where((numStr) => numStr.startsWith('-')).toList();
    
    if (negativeNumbers.isNotEmpty) {
      throw FormatException(
        'negative numbers not allowed: ${negativeNumbers.join(', ')}'
      );
    }

    int sum = 0;
    for (final numStr in numberList) {
      if (numStr.isNotEmpty) {
        sum += int.parse(numStr);
      }
    }

    return sum;
  }
}