package org.rasans.lambda.handlers;

import com.amazonaws.services.lambda.runtime.Context;
import com.amazonaws.services.lambda.runtime.RequestHandler;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static org.rasans.transactionsgenerator.generators.BulkTransactionGenerator.generateTransaction;

public class HelloLambdaHandler implements RequestHandler<String, String > {

    @Override
    public String handleRequest(String input, Context context) {
        int recordCount = 100;
        List<Map<String, Object>> transactions = new ArrayList<>();
        for (int i = 0; i < recordCount; i++) {
            transactions.add(generateTransaction());
        }
        return "number of records generated : "+transactions.size();
    }
}
