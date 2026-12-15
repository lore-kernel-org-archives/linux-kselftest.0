Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330678;
	b=LO/vydjmB5dI4VtJhw6YVANx8k/z+vwZ3nljVOEUGYaqxKSx4U/2t129KNqatp/M/D2/
	 4PByIJN/b0MA7TMxps59A3w3NQGFV15sBMz/lrj3Vknu2QNum5R1T9PcYuufi75QiolOQ
	 eSGLWIKERCewAGJ7tWaoyaRxztog3wqy2S+8XBs8vz2pVZhsSndeuWYNv5v/747NdYJcO
	 Y5ZT3UOXk9bSIQn9sUmv0qN1RB8WDEVVdRUzDlT6rR55OTviOlk7Yifq3xEmR16sKCY9T
	 6Oyt+XSspDGvVjcbVzG7kPml7LdktWv5nQucD1wlNOW+AcyrbVyl2xwVWFYOqX9ZtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
	b=RWpyzY3nXEu/UFnWm9fqVhsUgkkM2ZAjfvdSUyFlbjiZQw5Y8ow7G04uonur2tswXTGm
	 dHsvkwFIU6YBrn0QtAXvI6b5r3LbLOIB/sHlyz2akyUk+i03gNdcr+J8fxdomG1IyP77d
	 yogkacFTpq8YvcIUjlFNHim9JuMxShPOV8RfP9ppbjUJ1YTWVbGl2QPezXSk6Mx3xGhAO
	 1sz92GQ4W9vwFMiH7R3eg5bccMEvC6jggQcpKj2VEBw8kGlr/F+D2TDi7cSJy8MnrVDW+
	 X8xyWU2iXF2oxSAWruWL6zWl9WQ1oRExzZxRGtEUgN0mHuNbks3lLyd5VrKqYZh/IqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Eqe9y9tf;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3271E606A33A
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3271E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Eqe9y9tf
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c96db5e9aso63608485a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 02:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330677; x=1797935477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
        b=Eqe9y9tfIi+0w5OhAgd9Oef3naFnLwRSKHjK5Oh1dV5KVKimx/Zu5sIIKI1kjxksWh
         5fwQstc/niavC0x9cP7tAWfiu4/rNCO2UWjS0srf0NWYfovBcYKdS1c/cWlMyuxuKSWw
         7tYV3Bw9X3NRlE9ka+VU4QacojfZSo2ddW5l4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330677; x=1797935477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
        b=mBy8rNZq2PNr9T4I/SJGJGrTIm+++P7HdWbT0KtgixS29E3Zsfa787fNC7Ha5aKlBz
         4KH3d3Um/sU1KISDPZ5tqUHA+Y0bsVsfmtAzlYYec4KrHT06oS4nHPU7K+7Xe5Twk2oB
         uZgc0h/J3DdxzyyXqB1j6i62bIWKQFOEwgV4siXSrheZD510plASY+hDDiEXc7ELTdk9
         uH8RSdhmwnc0yIxLQGXto4Ki6dugJFZ5cTlwqEYVHeuMDD6cLsIJz6zmd6q2V+C5WXha
         VjfNSNELw/6uhXWVTzWJ6RXDzKL8yDGUaq4bhNRoPnIGfuLGhudEVjpdXvlkDYwY5YFv
         TamA==
X-Forwarded-Encrypted: i=1; AL+hErEuRSpC9GhgqOEGZYq+R+ggTj6zQkFxRCF8oGJopba+i3QD5u11c8PAY3ZSb38MK1XDN5ULR0GZzMhqmm4OhqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE41qsaTyaBceHTnUTtwR5Coq0HSkRQsPrDhb3bk3ewLV38pHRw
	IwXZTjBIZd/JAFA1QKjVpsXkcR2AGZibV3c8atW/sL25tEoqCcuwe3wFX8UtVLdTxA==
X-Gm-Gg: AZFdTZdx9JhFTO5roJNNMJkmv1WRaWK/5EQrp8yyza+FILblRIgdCp3su+7R+Nn6Ybi
	+UfdZ3npB2Wkmo4mXXQ7dO46P5Mjg7D5GsIVItFl47AUtL3mqBsS3UlZneJbUWIpfQ7yH/8JxV/
	wZ+gSrFQq8ikdGUfqdndMKBT5TM5177gqBTxlhXbU6qaNnPjbksVK1dtb49PsKMl6PUZW/cwYoK
	D1i6wjdzckLWK4uFVzggX/yPdEHEO+N0owHVJnxMmz2C3aqj3XMN1XZ2jIrM7GO9OSbwMqjTBVH
	QfMljidc8os7Wrg7De+ap0KLiPm/JOKep2DE+Bs4khtgFf0tcguF9oQ4amiDPkTVpYNrHCONLCo
	AMLDrsihraO62aL2X/zmpyQ2eEEtFiy8ff+Ki3an15hO56yD0IK1eqGsB9p0VCcXwqFDfuP8bpC
	OojC+tcsd1t5XmdNpgRuyxB52TMiuWNt3MvwY/n8YEni2Z1g/6XoqVH+oU8K/FwiCd9a2pjU8e3
	pBBsiKCcysOOi83RnovP9P7GocmlzS7DLnAG7pFE55SqLx25OivSXeL6P6HsHSErSDJcZw9bgZ+
	aYXRvezFGY5hUfAASP+7u+ue/2O6HXHfZrHHGXfTWjKkts/7plXM9Yi28EIZTcSI3z4d3oZy7A0
	yMHiZ2AtH0NJ2jZ3o7zkSMdB4HXLtBBw8f7BobOO+Qv+v8H0trovUw1YFiecoTfGAuPGK6RcrMu
	A=
X-Received: by 2002:a05:620a:4082:b0:949:8b84:289c with SMTP id af79cd13be357-94caec7b7c0mr300760685a.81.1797330676848;
        Tue, 15 Dec 2026 02:31:16 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:16 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v2 8/8] selftests: tc-testing: cover failed changes that must not commit
Date: Tue, 15 Dec 2026 05:30:28 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

Add cases for the fq, fq-pie, htb, fw and taprio change paths. Each sends
a request that the kernel must reject and asserts that the live state is
unchanged: an out-of-range bucket log, an immutable flow count, a class
delete that is still referenced by a filter, a failed fw add that must
not install its mask, and a rejected per-TC max-sdu that the next
schedule must not inherit. They fail on an unpatched kernel and pass with
the series' fixes.

The remaining members need a raw netlink request rather than a tc
command (a malformed size table and a gred vq count that iproute2
rejects), so they are covered by the series' reproducers.

Conditions to recreate the bug:
Run the new cases against an unpatched kernel: 9c28 and 244e report the
limit changed after the rejected request, 08bb reports the retry
succeeding, the fw case reports the mask installed, and the taprio case
reports the next schedule inheriting the max-sdu of the rejected change.
Each case needs CAP_NET_ADMIN in a network namespace (unshare -Urn is
enough); no traffic is required.

Link: https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
- 9c28: match `flow_limit 100p` as well as `limit 10000p`, so the case
  also catches a change that commits flow_plimit before rejecting the
  invalid bucket log (Sashiko review of the v1 posting).
- 244e: rename to say the flow count is immutable, which is the branch
  the case actually exercises because flows 1 is in range (Sashiko review
  of the v1 posting).
- add a taprio case for the rejected per-TC max-sdu: the failed change
  must not leave the value behind for the next schedule to inherit.

 .../tc-testing/tc-tests/filters/fw.json       | 23 +++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 +++++++++++++++
 .../tc-testing/tc-tests/qdiscs/taprio.json    | 23 +++++++++++++++++++
 5 files changed, 94 insertions(+)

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
index 24faf4e12dfa..b2497dcf018a 100644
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
+        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p flow_limit 100p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..dcecaaa22e5d 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,20 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "244e",
+        "name": "Change FQ-PIE with an immutable flow count keeps the limit unchanged",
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
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
index cd19d05925e4..a30e158802c7 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
@@ -328,5 +328,28 @@
             "$TC qdisc del dev $ETH root",
             "echo \"1\" > /sys/bus/netdevsim/del_device"
         ]
+    },
+    {
+        "id": "85b3",
+        "name": "Change taprio with an empty schedule and max-sdu keeps max-sdu unchanged",
+        "category": [
+            "qdisc",
+            "taprio"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "echo \"1 1 8\" > /sys/bus/netdevsim/new_device",
+            "$TC qdisc add dev $ETH root handle 1: taprio num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 queues 1@0 1@1 1@2 base-time 1000000000 sched-entry S 01 300000 clockid CLOCK_TAI"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $ETH root handle 1: taprio max-sdu 0 111 0",
+        "expExitCode": "2",
+        "verifyCmd": "sh -c '$TC qdisc change dev $ETH root handle 1: taprio sched-entry S 01 300000 clockid CLOCK_TAI && $TC qdisc show dev $ETH'",
+        "matchPattern": "tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2.*max-sdu 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0\nfp E E E E E E E E E E E E E E E E",
+        "matchCount": "1",
+        "teardown": [
+            "echo \"1\" > /sys/bus/netdevsim/del_device"
+        ]
     }
 ]
-- 
2.43.0

