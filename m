Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893179;
	b=A+9QBOENvxGs5gqzxAHnGIi0dT943tyAuFxcz36jiBlwC0z5IKqBLkIhUWCixnn262rp
	 rvzHvpksLQ2bQPNKzqyrmgQAtrMllrd22iKprnQGZw7GDTpL2S6Peif9ApKKJCxdgQRYB
	 2WgSBG499pRoI38Dn0eM71Ks3ZyFI63uegm0sLI1WiWrPznKl9gdGKdo0rY2U6obvw32m
	 Q7tAKxFxlym3mvcOwh86Jh0feKXkcM21EhI4ABtQsJpmjMI1DagTBkobhHIJEqb9jVhON
	 GyUdzLWCUypmvXkAseuuGed7ivInOVzNXSrzs+nNNpj2Phv30fgzxHTcwI4LVMvghkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
	b=W/nvJBR0s/Tb905NwSTVAGzGN7EYbLl5H7MpIJzEOFtDLE4rt5l7vBKTCb56WXcCI3UH
	 WzQ9OIXjSLWQwjKrUL5BFh50LviRa/elz1s9r5QYRAfSo9NJmLOuyfuX33pRliuO5jmfs
	 /PgFvoMxLImJCouwpsJ3E76V/Nplb0L7/KB7w7v933XTWhADljhQv+FZAJB5TMUzrRf34
	 FUA8fmVmYXHR4L6y5EqkA7QDxNTPLpid7ZfuHzt/0D+8frISzd+FzlsRj8hiTXiHoJm6B
	 ps4Ke4pSi/qEAs/y1uMYqfdIOU+JpoU6ZFquCoGRge8QTpYrAvBR8YvyTtHDIS77saA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="ja/BdmW2";
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7468D60A2607
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7468D60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ja/BdmW2
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f01145a64bso562664e0c.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893178; x=1797497978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=ja/BdmW2TFCNSpnJQEvqhu3urHLR6jq1IHe/4PZBQoGGlMuwqtfSNTfbfr72rkX2XD
         5twvd0//8AUVhavIaWc5hu7mRKq3trCQTxDo4npLYVMm2QTm6Bd8qwrWd0WXhYH+2QTL
         qJMTYkh+CoRaF1TML8JSemfns5r1K0TXPdP00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893178; x=1797497978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=Ar1aaEt3Or1leUv8XxuAqRSvlhpKdbJw8W4G4QEZOv52am9XV7/4shQpFsDExIA/DK
         YirJ/u2YiId/18giVzmdVZqg+cKnHuUCQpFrKD9j0fxTT0Oicg+UkbbLJkTZqTS0HiPb
         q81l409QdnqWuE/LaSE0DmhbOgYLeP0r/eehmekaeKieQqyH/MYG2/pYLTKljckw+bjH
         c7p/T+q/AW1z9Dsi5i8q+AQ8V/DFlafoxI/fXO8nSQBmF5ttyRrdJNaVCkpI4jUbvi+D
         6vXqpvAkoxV4/wckd2A+InwVkzBmZKCWUSd1waDbLkq24WmoqUNQQS2l6+mncm/DSdL/
         d9DA==
X-Forwarded-Encrypted: i=1; AL+hErGe8qlKYvn45uNKYV3Rv3rPKcwzghfwPD3+dcAMFeJroOzhd0ogwTJ+r6B1QAk/uhXiQ47knsFBJBLiQMT2TeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx9f3EUSSwT2XHqoch+zqQZWbexiGGrs4T8/pOFZSoBcwS2qBd
	9OYIhv7+Wjb44XYGu7+/SlDMI4GyLt5MKYtDieUDR332yCMC8MggkR8JvPf+9MUcIg==
X-Gm-Gg: AZFdTZdQTSyZSl9j+UJize84oULaN+ruozNwagL3QjukH8/MFxlYWai7XstEg0JKydZ
	/EsLCr25158iQYug1O/rr5Ig6e0ph05N/6bcg/z9Kjq1l/emz+0n0xI+O+X+RptrYi+TvhVIjqK
	ChgCgSAX97jk54sfjEBLCSIq9jOA1lTZJbQNeZ9zTIcx3xwXyrTdSjCJJAExwjyd9/7846nX3A8
	3845nvn+OSISFJWD6ckPA1ap3VuYe0Rf4OfVpTAeaqsHra2XNPrykzT8qNQ9JempFCLqPoyMsMS
	vcTUCAM6tIIXZFKlZzUGBqoQ+DbXeI8p9zMHYksoB9XKpCezRMqXowr1cOQFVRWwXxsEIZncwBI
	7dLkw3cLPSwCyNcw7oSeDp65be+6W1jEuUur/KbAWGc24wLSvtfg7RSIJBpVV2rfhq5IfB3zFru
	DVq8kF03tm9IjYfgn5hs1gyRW9dW664xOOrLDo7smngGvoYP5DF50YCaz6HaoQTdBDaM+vTisRW
	gAHkcPdOeZ+cVB/OV84xTyXoVFHXM5/3c957UCFkACbO790cGLSb176yphz9qjac63a8fh9Nq62
	ROmdpK3xqmN4Afl9rzSbVknFTIcmSOFZpxAVJQIfe0rZrV67WySC5Td+VZGmUYcYG3QiXU6zeIa
	G/KQg8qlWC+dedZeW+zjzmsmqn4/YH9K+DHBI6GH5TjEKS4yUcWYiWmDgbzdK/hkBwX4X4uVVH6
	nLs8qqAUHzzpnnqJxOKUImet5Enudzvivc635KRnaip4NoWDzPdQM5j2LDwfvj3gw=
X-Received: by 2002:a05:6123:2eb:b0:5ec:2c33:f782 with SMTP id 71dfb90a1353d-5f0532f21demr2649096e0c.22.1796893178447;
        Thu, 10 Dec 2026 00:59:38 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:38 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	victor@mojatatu.com
Subject: [PATCH net-next 8/8 repost1] selftests: tc-testing: cover failed changes that must not commit
Date: Thu, 10 Dec 2026 03:58:43 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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

Add cases for the fq, fq-pie, htb and fw change paths. Each sends a
request that the kernel must reject and asserts that the live state is
unchanged: an out-of-range bucket log, an immutable flow count, a class
delete that is still referenced by a filter, and a failed fw add that
must not install its mask. They fail on an unpatched kernel and pass with
the series' fixes.

The remaining members need a raw netlink request rather than a tc
command (a malformed size table, a gred vq count that iproute2 rejects,
and a frame-pre-emption max-sdu that older iproute2 does not expose), so
they are covered by the series' reproducers.

Conditions to recreate the bug:
Run the new cases against an unpatched kernel: 9c28 and 244e report the
limit changed after the rejected request, 08bb reports the retry
succeeding, and the fw case reports the mask installed. Each case needs
CAP_NET_ADMIN in a network namespace (unshare -Urn is enough); no
traffic is required.

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 .../tc-testing/tc-tests/filters/fw.json       | 23 +++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 +++++++++++++++
 4 files changed, 71 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json b/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
index a9b071e1354b..f96ae95f9d72 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
@@ -1392,5 +1392,28 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 parent root drr"
         ]
+    },
+    {
+        "id": "a1f7",
+        "name": "Failed fw add with a mask must not install the mask",
+        "category": [
+            "filter",
+            "fw"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DEV1 handle 1: root prio",
+            "$TC filter add dev $DEV1 parent 1: protocol ip prio 1 fw"
+        ],
+        "cmdUnderTest": "sh -c '$TC filter add dev $DEV1 parent 1: protocol ip prio 1 handle 5/0xff fw indev nonexist0; $TC filter add dev $DEV1 parent 1: protocol ip prio 1 handle 6 fw classid 1:2'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DEV1 parent 1:",
+        "matchPattern": "handle 0x6 classid 1:2",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DEV1 handle 1: root"
+        ]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
index 24faf4e12dfa..9850915e8034 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
@@ -399,5 +399,20 @@
         "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "9c28",
+        "name": "Change FQ with an invalid bucket log keeps the limits unchanged",
+        "category": ["qdisc", "fq"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root fq limit 10000 flow_limit 100"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq limit 5555 flow_limit 6666 buckets 1",
+        "expExitCode": "2",
+        "verifyCmd": "$TC qdisc show dev $DUMMY",
+        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..74462ee71603 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,20 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "244e",
+        "name": "Change FQ-PIE with an invalid flow count keeps the limit unchanged",
+        "category": ["qdisc", "fq_pie"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root fq_pie limit 10240 flows 1024"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq_pie limit 123 flows 1",
+        "expExitCode": "2",
+        "verifyCmd": "$TC qdisc show dev $DUMMY",
+        "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 10240p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
index cab745f9a83c..aadbb1a00add 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
@@ -257,5 +257,23 @@
         "matchCount": "0",
         "teardown": [
         ]
+    },
+
+    {
+        "id": "08bb",
+        "name": "Failed deletion of a class referenced by a class-block filter keeps the class",
+        "category": ["qdisc", "htb"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root htb",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 htb rate 1mbit",
+            "$TC filter add dev $DUMMY parent 1:1 protocol ip basic classid 1:1"
+        ],
+        "cmdUnderTest": "sh -c '$TC class del dev $DUMMY classid 1:1; $TC class del dev $DUMMY classid 1:1'",
+        "expExitCode": "2",
+        "verifyCmd": "$TC class show dev $DUMMY",
+        "matchPattern": "class htb 1:1",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
-- 
2.43.0

