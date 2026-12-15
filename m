Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360918;
	b=Ntm0CnpizYSXx649Kz8kT6TsIIM4BDe5EmvM+Mvlz+5087uo1YtZhkfAHgW/V+WEuCiT
	 fewJRwe5XkMTMn1/difJdVx+QDE1p7REI86wqGN9FaX9MHugQ2qZSGbKmorhj88UBnFZf
	 23tntmMueKVtsqAQBwqNZZtkoZJEvBmjutma9euK9uxnGEssdF9eEetXl5L3O5D/vsUNT
	 nRZfWUwLraYSNC0ZTvGwfT/U3V/nSXKv2S9dHd9gkv7XY0R2Br4NQJyAYR2EzagCCT8WS
	 KicMd6nIeMel7gAdl66O4/tS5i8iQbojfugCgw7BtRjGbbKGU7VB9735rmBKCMCPabw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=Kw7lZ5X41hA0nAxRauAg+EEmWxY3Ek2toqCN2CzxnrJyPnhBh9HcjPlnMaDnqI12HN+8
	 eAKOAw5tfDBo0V+1lVLSQWBvbnjZPPmuEUexbw4L2rVViH6rCaufo9E6w+Qj8QSFsDFBM
	 M7mAd4N6FcnHON9fj9WEIBxCaMq1j8Dmg+PKXSQ3uci7TXGMPuC0omZFA8DwxhcFrNfe5
	 +skfQno9DJOQWxGqgeybBC5+tKP7S171qVKDjwJ6ux0c6wM2UsTexBTKddLkoJX0iZU4w
	 oFncsGxdzRmtPRcnNbVxmcpStVU7dzaueoAAfRFSRAU28nSjdpvAWGp2nX4xMRML8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C41606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so683409b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360917; x=1797965717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=TgOJ3DHWnhLRwoq1cJT8f0vWivXv/QoulAAo0SrlkX0y/rRw1AO5xBPvYrNaLSm+kN
         nt9umLKKMu4gLOI1JN8HLtOtt4nOaHHoSQyq4MRQFofTw4w4yWX9N/wMixfxyNgtTPIz
         2HRjABd+gzVm9W3PYzN5P9sDWeG7HgrAdJOzWwU773zPHoGs7lOfd9MBcjWIPhA2s4Wg
         5390rXdqBhMqjV3LPQ2eJ+9Kb+FmN9w6FncopRPPKv5jcB3pRHG1RKpy6z61ks9Kg9sv
         MPP5TC/J647iVCHBjwBZy5LxT2T674EwUrzJ7GWixwDQT19WVFa6N+B8lKOSLx80siUO
         vzKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360917; x=1797965717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=A+TcnffpEGzcYXfya3wEsngMF1eDRBdT4FDHmj/fpd66MaB2kHXJqpIgk5a3JwZJwf
         9TNbmwHtMAyc8S6phZnp+VioP2QzsF7gFsgGRDUQh/ffC4sKICpXWtx4PS4fbcMbuKDc
         Hat3oLAeUeYWrOcc8I0uJPaLC1J+0FrD1Lo7vgPvzQ/VPbVQ2dxntroOFiobRlZuf1Q3
         P+oWLCL4lYCN9FIO+JQzo41YPQ5y2YLD5kscnF3dEOLB3dYR09TPYGynaLJwDnR+g0sL
         ANiCJGOADI7zk7YktN0hplrnY3of0Vyd7q29NrEGbcJKHxtHdY4KRddQPLsALAI1FQ0a
         eBsg==
X-Forwarded-Encrypted: i=1; AL+hErEZpZBTStOvPyieiIVvZBn2j++XrKXbLx0XbKRK65ssykhV3WcH1XQdGVJgexlIIxkRDmdwZmfvOIpCmzXnqGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgPCVBHyYsSIPZXUAbNSmQluW/u+QidZ2PSCygq98aiKIKpKH6
	B5CjzRF96QkVqBD/dMHXwNEpPkX5PT4vjJj6vsEfwYEPNXFytFx/RYQi
X-Gm-Gg: AZFdTZfXhiy8Q5Orv/lh3oFeyyYAItk5lqV81M6DdkQKA6NUHcAA46u0ghYIneIPDkU
	S0if0HHlEZc1P6bKPWFeJOYpnRSO3xzZ4ahs6ptyuNxeOf4jAREJjKsmUBeAIsuapGT7SKvzntg
	ylQAG85sn8kpDn+pY+CRi8nNB9W3r3WrWK/mZdewBrQ2u73M4CEncmGqtRZA9pw0RkO2CF2NVj1
	xgi+XM+m7vnVxL7OKuWRJuQy6NnX1k/24EDC2QLc2wiKzq8VqVoE7lN+g6Qex3YZuxFfCQb33tl
	0rJBkSt/ip60qHT3f45ub4bjE+aScOCbxsFVLi0EsOTAv9NDiOjwlHdbt+brmTxyNjvfEx6LjvY
	pbm+pxY1Vi1K7VV7PD1rMd4mucylkZZRCTXigaF9MDEbev3WzVexVGOpPJYvj5Ib3G7fVsFuqc8
	Z1wzz7um9IWFzI3ObVFliNSyWVS7M4FU3j9ov0ZucH45vcau2z5cehsV81JT+ZvgWaDU7t2gnPi
	wHVEUlHq9S8zBHxvTmcfTHVr+1mE4ohEiLaYkcZ16IN67gM9Y3AsTxO4PlROETC5XQSNIaXMA8f
	KpZvaOPSZvRSmxYsY0TfUrUpMwmrHaLPuDggpjDcvp6sdbP01TdB8nJqymoOqmcB444DobFCfG6
	VZM63dZo4VBBLs69f2bGZBwfyw/rG2Jw21V6pIbnwlRghMsUYLQ==
X-Received: by 2002:a05:6a00:124f:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8e9eaea5571mr8654326b3a.44.1797360916971;
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Wed, 16 Dec 2026 00:24:32 +0530
Message-Id: <20261215185434.389210-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

Add tc-testing case 83c0: build a TBF + fq_pie hierarchy on $DUMMY, push
traffic through it with ping, and verify that 'tc -s class show' reports
an fq_pie class.

The per-flow counters themselves (prob, delay, deficit) are printed with
the companion iproute2 change, "tc: fq_pie: add support for printing
per-flow PIE statistics"

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..15b2667285eb 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,32 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "83c0",
+        "name": "FQ-PIE class stats accessible via tc class show",
+        "category": [
+            "qdisc",
+            "fq_pie"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY root handle 1: tbf rate 8bit burst 100b latency 100ms",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 2: fq_pie limit 100 flows 1",
+            "ping -c 50 -i 0.001 -W 0.01 -s 56 10.10.11.11 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC -s class show dev $DUMMY",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "class fq_pie 2:[0-9]+ .*prob .*delay .*deficit",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.34.1

