Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552483;
	b=0HeDCcCdPrCdSbJQcZwuZLABfIiAeeq/bJg7iPJPjUjk7GZ/TDPOqMQZVhRm6KW9Dths
	 yUp2zsJWIPZgtteMI1U11P0lJ4maFtoWIOKW0SqEfhnbIxHwd3gZe2VEbs8QVzxRwedhP
	 tGA/X0XV89gSyfKpKAH5Q0FdE4hIYDRuVKQb1YcmQQOwEiidgTUQjJx7Q/PSggFR5EWd/
	 RQ921Z8wyevOhWhLw5yrhSfieNjqcWemMp+tyOWKmtocaeikrT51jP2QOtpxoZfUIwDI0
	 fEpG9PrBoAdcB5Avj7OHqSa7pU5xx2dpvG2U4NH0iyIU6CxftxLUYLGYJfnsDLjMGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=63bnIuy4tCCK4SwhEZm6yxE16tIo8u9YqxsolKCDZJw=;
	b=XHIPcy4OSWCAaZY1lwv4UNYNDcjVsgMq3Bs3hnr/ryreFx7eR/bYIPGAuYKgEq0Ht2Cv
	 n5Gn3JOIj8V1wVZARzApIeNeppVlTZ3/nVGaaX6ywBKkI6QyMO97IrkZ7csnds68SP7zx
	 CChTCRecJI3ymqQe7y3RGGcqyJafR8Ze2ntkZwgIGtjIz6EtA2jgZUo1s9hzspVjWt0z/
	 C0FBy3BMH3Mf1v33cfNdI7V00fohrJm5y1ZVxqO+PiGPKON/t7ZMiMVOqlKGWFQ4BFv5w
	 Kd6pkcI0FuOMzxE2vHkcufMvgp1uGTQqs5tpDPrXcN/WcGfJDq6Celc552q8gwlsSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GE8aUaKr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B535606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B535606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GE8aUaKr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so3292384eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552482; x=1797157282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63bnIuy4tCCK4SwhEZm6yxE16tIo8u9YqxsolKCDZJw=;
        b=GE8aUaKrHBrkUwmdwXCACBVWDj4wUZH6rygWBQWmi8ZtZqtnKCfU11Er2CEteKKEl+
         8/QNgoEiK6KNnc2V8D2A95QvOukZIoMjq0pNxWY4yNoOILjlpb/WacRfKJXQW3uTXS6z
         Cv9RcxHjLu4jjgt9LHNkunz+H/pZxkOj/KCeu/d+ys8+wo9Izo8QSeGuG1LYuiG+xcUE
         hPTCTkNak7LfNbRFEAl611utjFUagEFtxoOp+ocqfXm0/JyXrND2WsnkjKA+InOUF/oE
         mSFpvEXKcTDzUw56Oc7otJLFp/bbNWLZluyxBuATFl8fkzZx5WAsy2Rtl+CNucdYez7z
         Jo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552482; x=1797157282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=63bnIuy4tCCK4SwhEZm6yxE16tIo8u9YqxsolKCDZJw=;
        b=jnHL9EwkS6Le2nG6ODBN3QH+eT+SyytlCM+o3Xb3vtbEpSifRO9ah/ngP+dbsXe+sJ
         EARpBpEmGDvVHVvKkiq7c22u4J0zMWQsuNvtYglB5rcXY80WVvQZVQ97jTcu/GSR3e24
         a+0rJakeU5Xlsp/jjbKoJlnRVlUE2W9LSkFQjj7jwWrq88ZHzv0aG4WyLHASPclKs6lE
         3SRmeZY9JyxeKvjgkj+XJk6TlZYbboff6Wi1cAfFTBywMOHcBGvV/f1TsCWBimqzlSmk
         SeP7HF1radYrTSOAQ+HxL+cxwUTEeTaskKuGqh5Ufl+bNVlfcGpUP7oIttD4WMjHHFLC
         YGWg==
X-Forwarded-Encrypted: i=1; AL+hErEtFbKJcQaeZorHL9fA+V3Lu+OVM+g7tBxLeN+tNweAGWJNIH3SOM/M19OP5Oum83QJXGAHj3BWpV3CHMTvMaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYIbyZ1J8J5grEjrftFp+dyyvNzfUNCPbnfT8W66jCOoaagpLU
	Ba/WjcO/p/IMC1ReROl4QAnpZB9aS41KqrSx2crkgPCoD/KVGTg4J4g=
X-Gm-Gg: AZFdTZdhvAgl46MlC6KdHs/hQ7qsPXJMfZ6vPRQYnQYAikKpupwnp0NUlDycJU19pgg
	4pSyfhLoR0oS8T/o3+8H4INbp5P3TBjSvxyqt8ITk+r5/EmQ42+GGQlz6ZrvHTtucpk6ZOl9H6/
	T6td9t9lIdJr3HXTU7ZyQ11usmUSvRmClkKPv2IIbQa3gmZYlkJhkzzANp6tnDwCDxDAqW/thUM
	qnboeW2LgeYw8Xkjjxdy8QcqnHvBj+X7N4+CaVkHLW64IUmrG+w8Vlffknzqz9xWWqhMKuGHlNV
	SC1CZzW2/abc6NUBVNT3uYdBJFuTYd5dzbRiJhR7OIGiFMC/PuWgNTrw4X8RywxCLX3eFiJtTcF
	xzm8wAWWtt1y7nzS+G/pOwA/80TJM+wGj0+7HUVj+zEjCpBXv6s0SqmfutLFKDU92nvV4SvxmBT
	cZs429SRMB1YWz0qQgtlw3TFUqiNs/wbt+KqGaGCWA6SR5eDoO64amnD10t3rPVkJ0dzTp90bcY
	k6u7oDgI5C5VaNcA0QbOo7KHDjb5FHM+Lm+4r76vkU+6c65urC6kbS1O4RPun0pQm5J8qTNfgWy
	LkqgD7RZTOQ+h+EFcykI
X-Received: by 2002:a05:693c:4153:10b0:389:147a:fc4d with SMTP id 5a478bee46e88-389147b0693mr1596547eec.39.1796552482100;
        Sun, 06 Dec 2026 02:21:22 -0800 (PST)
Received: from kali ([39.52.248.243])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm33937507eec.21.2026.12.06.02.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:21:21 -0800 (PST)
From: Muhammad Umer <mumer.mobi@gmail.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests/tc-testing: add gact goto chain cross-block bind tests
Date: Sun,  6 Dec 2026 05:20:12 -0500
Message-ID: <20261206102012.2264-3-mumer.mobi@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206102012.2264-1-mumer.mobi@gmail.com>
References: <20261206102012.2264-1-mumer.mobi@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add two gact cases: binding an action whose goto chain belongs to the
block of another qdisc must fail and leave the action untouched, while
binding it from a filter of the same block keeps working.

The first case fails without the previous patch and passes with it.
These tests were written with the help of an AI assistant.

Signed-off-by: Muhammad Umer <mumer.mobi@gmail.com>
---
 .../actions/gact-goto-chain-block.json        | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json

diff --git a/tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json b/tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json
new file mode 100644
index 00000000000..147c5200b52
--- /dev/null
+++ b/tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json
@@ -0,0 +1,54 @@
+[
+    {
+        "id": "23ab",
+        "name": "Reject binding an action whose goto chain is in another block",
+        "category": [
+            "actions",
+            "gact"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr",
+            "$TC filter add dev $DUMMY parent 1: chain 5 protocol all prio 1 matchall classid 1:1",
+            "$TC filter add dev $DUMMY parent 1: chain 0 protocol all prio 1 matchall action gact goto chain 5 index 77",
+            "$TC qdisc add dev $DEV1 root handle 2: htb"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DEV1 parent 2: protocol all prio 1 matchall action gact pass index 77",
+        "expExitCode": "2",
+        "verifyCmd": "$TC actions get action gact index 77",
+        "matchPattern": "index 77 ref 1 bind 1",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DEV1 root",
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "8ada",
+        "name": "Bind an action whose goto chain is in the same block",
+        "category": [
+            "actions",
+            "gact"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr",
+            "$TC filter add dev $DUMMY parent 1: chain 5 protocol all prio 1 matchall classid 1:1",
+            "$TC filter add dev $DUMMY parent 1: chain 0 protocol all prio 1 matchall action gact goto chain 5 index 77"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DUMMY parent 1: chain 0 protocol all prio 2 matchall action gact pass index 77",
+        "expExitCode": "0",
+        "verifyCmd": "$TC actions get action gact index 77",
+        "matchPattern": "index 77 ref 2 bind 2",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    }
+]
-- 
2.53.0

