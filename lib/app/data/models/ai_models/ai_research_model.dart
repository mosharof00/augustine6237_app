class AiMarketSentimentModel {
  final double backPercentage;
  final double opposePercentage;
  final String consensus;

  AiMarketSentimentModel({
    required this.backPercentage,
    required this.opposePercentage,
    required this.consensus,
  });

  factory AiMarketSentimentModel.fromJson(Map<String, dynamic> json) {
    return AiMarketSentimentModel(
      backPercentage: (json['back_percentage'] as num?)?.toDouble() ?? 50.0,
      opposePercentage: (json['oppose_percentage'] as num?)?.toDouble() ?? 50.0,
      consensus: json['consensus']?.toString() ?? 'NEUTRAL',
    );
  }

  Map<String, dynamic> toJson() => {
        'back_percentage': backPercentage,
        'oppose_percentage': opposePercentage,
        'consensus': consensus,
      };
}

class AiBetResearchModel {
  final String betId;
  final String topic;
  final String summary;
  final List<String> keyFactors;
  final AiMarketSentimentModel marketSentiment;
  final String suggestedStance; // BACK, OPPOSE, NEUTRAL
  final double confidenceScore;
  final String riskLevel; // LOW, MODERATE, HIGH
  final List<String> sources;
  final DateTime? generatedAt;

  AiBetResearchModel({
    required this.betId,
    required this.topic,
    required this.summary,
    required this.keyFactors,
    required this.marketSentiment,
    this.suggestedStance = 'NEUTRAL',
    this.confidenceScore = 0.75,
    this.riskLevel = 'MODERATE',
    required this.sources,
    this.generatedAt,
  });

  factory AiBetResearchModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final factors = data['key_factors'] is List
        ? (data['key_factors'] as List).map((e) => e.toString()).toList()
        : <String>[];

    final src = data['sources'] is List
        ? (data['sources'] as List).map((e) => e.toString()).toList()
        : <String>[];

    final sentimentMap = data['market_sentiment'] is Map<String, dynamic>
        ? data['market_sentiment'] as Map<String, dynamic>
        : <String, dynamic>{};

    DateTime? parseDate(dynamic v) {
      if (v == null) return null;
      return DateTime.tryParse(v.toString());
    }

    return AiBetResearchModel(
      betId: data['bet_id']?.toString() ?? '',
      topic: data['topic']?.toString() ?? '',
      summary: data['summary']?.toString() ?? '',
      keyFactors: factors,
      marketSentiment: AiMarketSentimentModel.fromJson(sentimentMap),
      suggestedStance:
          data['suggested_stance']?.toString().toUpperCase() ?? 'NEUTRAL',
      confidenceScore: (data['confidence_score'] as num?)?.toDouble() ?? 0.75,
      riskLevel: data['risk_level']?.toString().toUpperCase() ?? 'MODERATE',
      sources: src,
      generatedAt: parseDate(data['generated_at']),
    );
  }
}

class AiMatchedBetModel {
  final String id;
  final String title;
  final String category;
  final String region;
  final String? deadline;
  final String status;

  AiMatchedBetModel({
    required this.id,
    required this.title,
    required this.category,
    required this.region,
    this.deadline,
    required this.status,
  });

  factory AiMatchedBetModel.fromJson(Map<String, dynamic> json) {
    return AiMatchedBetModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      region: json['region']?.toString() ?? 'GLOBAL',
      deadline: json['deadline']?.toString(),
      status: json['status']?.toString() ?? 'ACTIVE',
    );
  }
}

class AiChatResponseModel {
  final String reply;
  final List<String> suggestions;
  final List<String> sources;
  final List<AiMatchedBetModel> matchedBets;
  final String? provider;

  AiChatResponseModel({
    required this.reply,
    required this.suggestions,
    required this.sources,
    this.matchedBets = const [],
    this.provider,
  });

  factory AiChatResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final sugg = data['suggestions'] is List
        ? (data['suggestions'] as List).map((e) => e.toString()).toList()
        : <String>[];

    final src = data['sources'] is List
        ? (data['sources'] as List).map((e) => e.toString()).toList()
        : <String>[];

    final matched = data['matched_bets'] is List
        ? (data['matched_bets'] as List)
            .map((e) => AiMatchedBetModel.fromJson(e as Map<String, dynamic>))
            .toList()
        : <AiMatchedBetModel>[];

    return AiChatResponseModel(
      reply: data['reply']?.toString() ?? '',
      suggestions: sugg,
      sources: src,
      matchedBets: matched,
      provider: data['provider']?.toString(),
    );
  }
}

