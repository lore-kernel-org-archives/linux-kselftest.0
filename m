Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427998;
	b=ETI3yVEmcXBv4cTOZ0OoaE03pqXLs4io42BdE5ENIxCbvkiL0rnOeQE+JugoraPF/3ch
	 p6wN1oPsOryb5J3gU3rHONKGvxhV6B2IW96mMIF3sqxFENoIARRunQs5A5Mrtpmg4NFhv
	 rJdK224E/n8vHm6JJwU3aeArsTEKfKTf3x5FLVqhcnzVFWqPc2uEV0E9rxtQkeSdzFxPn
	 8I9GDc2KWXCLl55ZI10LY8cn144d6YSJFTWCaWXqdiUlQ/li3ZeT+SWZ3oN9YMBEST4Wx
	 BlZe0SWyOQ7Pi1vgSvMenjXd8aO2ocIw3+ZOnP6hzRf4LCsg7H4Gzo5ocQRGgJsGl2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5lH84FbXNbjYdUvGVr/IUvWsHPPa1zpdFt4GVMIVX8=;
	b=raSSXwJQCdIXl49seHNWJbivIF0QAHgqE9HjsvyQdFe5LtyyY8eRE++q3NEXkqMCOJDW
	 PZTQkv+vQMqi9S0wtPk+SDSWN5kyceF+uUvuE9KHDnU5Ri3qDU4ohwEZtC9Dr4kCL4Tki
	 U4qBtnFZ9ykyhUzaUjAsiloJRS34nQeMDLmAxAs3lwp5Ql/sd0uJQFKqP9az6CO3r0FNz
	 CdecjTMi45P7c2yNbl5cZg3oQx3b4perXVabKYrr7fQaBDIKvvXj1hMKxODyDkkQwrkeX
	 L14RJVkPiBjLJE+j0rnivwLDhWusL89NZdATl1tJD64o5jj17Kf5zP3/+usru8ThLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=M6Tc1k0L;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FC9606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=M6Tc1k0L
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a08e4f95eso172696885a.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427997; x=1798032797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5lH84FbXNbjYdUvGVr/IUvWsHPPa1zpdFt4GVMIVX8=;
        b=M6Tc1k0Lk4SDOCRtvZ1GXij0+a4yTndYyK6qWzA4jp52c4DcwrX6iogitqVNiSrxDJ
         x6iisLhrp2knD7lqttfZM/7bOqNuSqzEvr5R+z4Q764BCabpsQAduCgQ+7f8iQdGoYvD
         pHxArtU+NKRYSD/E3iPvWnlRFnTkZk2ZE+j2o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427997; x=1798032797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5lH84FbXNbjYdUvGVr/IUvWsHPPa1zpdFt4GVMIVX8=;
        b=WDp5tgiUpC0Cl1xVefjvRyZE/xgp4Gz+c2deUobRrYd6tSJkUCq66zCJFtkALod6gF
         YsCK8JEi7F/3r4o2zBU0Qo48F0ANLbNwhOS9shvFHvKhy5wcU21ocX2xHrfBjQASHYYS
         lTuEoiBPiukGnSmb8nWozcHkaTOyHMIiU5HRFvbJHhTkCsErC54oYm0F+sb/uuapMlNn
         DzrdovDRdFP/XVERg8qU/ycU0eg9DrCT+sl3xKC6pkSQONnAXW+S3BSqE2vXRwFAvpQH
         JI5I5IIs/K3nGCvcVZ8ODsq5DKXJdXxRGUpgeZdngYRoSFMax5ZuxqIA3FxPl+6IEzdN
         Gp4g==
X-Forwarded-Encrypted: i=1; AL+hErFNWiyNoEh+q7C7PuF2JMWyhBtIyIwcNFfxdwgo5UQ0UYZHlZ4pb6MKLplSZf37U03RD1FYEKQd+QGe58s4Tak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz0urM3U4SQPQlHNRCE5O00iNf1nfQ00WlQjfdl9lXYrSLkhwz
	c8IeU9AtPgAvD4SPwlEpmz3MSQdcUC4qxxoGVjTh2Rn/UOFsCfAiOHyZ4Mi5AQOJWQ==
X-Gm-Gg: AZFdTZfUUYY7ybqz5PLGLHGadqmls6WcgXfYDkILa5f0XUDEzJBGtUXiHiCXfNNbHc2
	zzOMVdHjeqbx77OfhnNSLMfra1F0Oo57FEvo3ngRq6AQavFprGtqIqzjxnAHj3v2Mh5nXEyCfFt
	RyLu9KDvLAsdw5TZFShuVAV/rpvUGZzbtQ2r/UNBlgnfinS5KxRovUUvQQLwx5vqDf9BMdzRvTp
	5UzJajmcxw6mB1F3khl0xzrdn5z4LiXF1EPCDT0yf7Rj5fMBgotTJsWYdI4BQLVKu5dGJWdWnFt
	wss8JP7lii3+HF3TC7EMlHFbbf/6FTn8f9Hfqaelz2Vr1LPDnFJLmGmnU2WsqyG6aknQ4FdoaOI
	w95XaYLhRByJooKpadAoBTmpf8dn4bKUlllkEYutxU5sO5zMuv8giin4FTN3Bgr6ssaqn8hfxmB
	d88au5XE7+G+69VzBQe0AipFWDSvjsSdchv730UYHBv8gbSJTTaYLaYaSmKdWjmYPqQQvJo0Rjq
	AtyLWXHdtmu2bjkZYAdlKXz6V7Wu8G85+j6qaa5H35kbEDn9DRnVLXa+hSVBnUp+Tq/IRjfmueT
	4fnaiX072IJcA/Z0HirVjqZeb1qwO/LNp6FbOL2SGlydhZeVfJxEbYnGSjbBvhdZH51buOEqyJr
	kDh1fVU8InrFyCzuBsKzUpkmNjnXuCJeGXPuGs+O/7cnMK5b2d4CX8lPE4BcF/RvEf6oGtrpp88
	IaOTWVCR4jmm9LD/HWTPSX
X-Received: by 2002:a05:620a:2681:b0:949:bba7:5708 with SMTP id af79cd13be357-94d8071d6c6mr356564185a.56.1797427997118;
        Wed, 16 Dec 2026 05:33:17 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:16 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH net-next v3 8/8] selftests: tc-testing: cover failed changes that must not commit
Date: Wed, 16 Dec 2026 08:31:56 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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
The fq, fq_pie, htb and fw cases need CAP_NET_ADMIN in a network namespace
(unshare -Urn is enough). The taprio case needs root in the initial user
namespace and CONFIG_NETDEVSIM=y to create its netdevsim device. No traffic
is required.

Link: https://sashiko.dev/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v2 -> v3:
- 85b3: wait for the taprio admin schedule to be promoted before the
  dump, with the case depending on jq for the wait script, so the verify
  cannot race the hrtimer and falsely pass on an unpatched kernel
  (Sashiko review of the v2 posting).
- document that the taprio case needs root in the initial user namespace
  and CONFIG_NETDEVSIM=y to create its netdevsim device (Sashiko review
  of the v2 posting).
- Considered comments from Sashiko on the v2 posting:
  https://sashiko.dev/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com

 .../tc-testing/tc-tests/filters/fw.json       | 23 ++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 ++++++++++++++
 .../tc-testing/tc-tests/qdiscs/taprio.json    | 24 +++++++++++++++++++
 5 files changed, 95 insertions(+)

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
index cd19d05925e4..10e31ba789f0 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
@@ -328,5 +328,29 @@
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
+        "dependsOn": "echo '' | jq",
+        "setup": [
+            "echo \"1 1 8\" > /sys/bus/netdevsim/new_device",
+            "$TC qdisc add dev $ETH root handle 1: taprio num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 queues 1@0 1@1 1@2 base-time 1000000000 sched-entry S 01 300000 clockid CLOCK_TAI"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $ETH root handle 1: taprio max-sdu 0 111 0",
+        "expExitCode": "2",
+        "verifyCmd": "bash -c \"$TC qdisc change dev $ETH root handle 1: taprio sched-entry S 01 300000 clockid CLOCK_TAI && ./scripts/taprio_wait_for_admin.sh $TC $ETH && $TC qdisc show dev $ETH\"",
+        "matchPattern": "tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2.*max-sdu 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0\nfp E E E E E E E E E E E E E E E E",
+        "matchCount": "1",
+        "teardown": [
+            "echo \"1\" > /sys/bus/netdevsim/del_device"
+        ]
     }
 ]
-- 
2.43.0

