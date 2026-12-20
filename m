Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786370;
	b=StAaJTU9TOsEQw/JVtOx3oaHDwU4u920HKU57NPjx4oNFACWsS0PrD6AhLgtNITvUwYA
	 9nqP+hOm0R9qLMT6UWT4tOjXNg7IN869BYCE69P8sHPHL+H7Q49BBq6Lw7BjZyLpgj8sB
	 YFFBIBpyJg/nVh14K5keaMzM/abNAjYiJZ39+LoGttkMW+aO7kNzn7/g3uNAzANN/kg+A
	 UOKasxLZWzXDvSY7DfZn7z4kEc+iNhO2tbyQnGa571H/WEq0CGR6R+HNI7MWYsaSn5cHj
	 A34B2f2HFUZlmDbwrSHn4kAjmDynvIdLOE8RZji7IQ5IsdbfKoiKUaZBjoy3Qm9QoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
	b=Esltxz+BL72Th1wPTgzpJh4ar1IuPP1DCkjG9iBus9wa7AQ5R5vqGDRvwvu7CeCBsfGr
	 5cB+Dq5gPIl53R+Oc+G9ijPNk7bc4KDZB80zeiUQIcXBNUtOT3GZJ2qfanHBs48l4tgkL
	 dZMn/V7r30sMdCj83PZRXDnyZK9dU2DWDbjo5Pfp13zB6EK+800Yz2g7LBvLJLGsunPS+
	 TMLs9ASS/Zbh8h45WJqs6DCWUHn5tVlf8gyOXhplWlsIqDdd/6H7KO9hWYklEANrisOUK
	 rOms5OpeRry/9C0wrsbAUrLJc1d9Tc1mIZRQO7+2Er5RYVaBX/WntkFdyH4mKUmgaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VKYDR55v;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9F3606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VKYDR55v
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so249213985a.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797786369; x=1798391169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
        b=VKYDR55vKg2TcE9xPFC7FW8nO0CzcCnA1QcmJsan7VInKfaoT8oTwutffwsXZ0tFSO
         sUPBuKUNz+RgULlWo++9o1A2teRn+vPaDn1JhB6Ucn/KrUuJsi6MqgUCYAGjh3ny1cbm
         jKExGfI94RCKcyj1q+mF3yMkOXkl6Q9gF3HgU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786369; x=1798391169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
        b=06FDzJorJFqVGhpLZxO3BUwtiLLFspgO0ZvewKHgvdrDhlpr0DdTJ6wo591+113qyU
         G3bCknIOK0AoTAYSHe8teigCweA2uZf1NeRstI2HVL9V5GpJq6ruWi0hJyrq02XFTRZR
         AK11RNScly4V6pf+aty+NpgRK/GPSpn/ZLN2ynlT6e8D2Mup/5P1NIBcqMn9rNERaiFu
         yE6Y9a/TEBi6zItEARn8B6mvhQ2/LcA4lNbNx/fpCu3fDitpjN8m4ifKVb3d4S7SyKyN
         Z4CPYFkBu0VEDYWh89nIEveRSGPWlkpLhnN8mmD7e9OyrfjdOtEz7mf+8kjrFCSP86r3
         QH4Q==
X-Forwarded-Encrypted: i=1; AL+hErEPSmGr026JmJ7GX6RMAGJECtijJpGcEXNMIGYtoQB6tWRqQc2Kg880Rms+xCwsr0RYFlcI8/RjuTdBYXNKzMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQytFfrChNrMuXs6RpzWfxszmfgaw9lxpp5qAb6o/uirQ9+ULk
	lJB3UAfGANjyGFAP29msrcVxdLjvDQx60L/eJtb4bJw8Oy4wGpr4ZA5WtY5lYR3pyQ==
X-Gm-Gg: AZFdTZdP6yl10hBoEj7QEuDdstHXPb8fM1nWaoelIE9MhndWJYGplwazuK75W1e5Bhu
	HYyVxJ+k8sW70TurYRtFsg+8mtRFp29MJ+lDyNP5pof3HVoh+1NJRi157KES4XRDXVa295jgvnA
	n5ZPTM/7s2XZfAe+D+3P7oHGHKsEDLGscN+SxjGyn0YSi1gU4qj+jqTXkxlaZDR1LHVk1WHz/3J
	Exe/0dTlibfefrzB/swkIyUO8AacRFfS+riBHa1Zu4HNg9X2Xe/J1YjPMCVXTu4UgtJ8sPlykKz
	Wplq09vGvknzaj5SH4fMm166HUs01mCiTizTNiulOvmGuboOnHG841HQDp41GCdDM70e/YIJJnt
	oTfuT6RNaEFTa7HaDWYk6qylDpxC4HQaowTz6OeANvLE5R+TwAaU0zJITgzV3y4GWCXsymBhBVO
	sFH05hO6moIAUEtusOPNyReTo9Eal9FbeZhWwsABWxo+XO1QGM6WMp2BObNY+kmHHiq5c8b9AcB
	4GYM/x+imuMI4uaaDkjY3KGBjpt97RquRU6X2ifIHiJ4oPAQs/13l85kL00AuA2NblNUk13R+uw
	CYm/tseHgB08nGv+loqyC6hFoPC4KjSnnwEpvpC2oQaI/uDt70bjWTcxmVk9L8BIAsZk5CKtWb1
	7FOEv+wVQA8fK8Z0CYF5vU4ha0lNY7vcAZ1rd5dAsWVzAm81rP1ow0FZTEb3EDhJTmY1FfvHfHB
	FMFqeCjHdAEFcHSg/rm5Qx3IytxYu+mfb/e3ztSZ/NIG7ZcblzRbX1vXtbFer8u4fP5EbRr19Gv
	3A1Y1OvLHkma0Z5yzed/s3nzHqNktYgn1Q=
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr613015785a.81.1797786368434;
        Sun, 20 Dec 2026 09:06:08 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm309925785a.29.2026.12.20.09.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:06:07 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH net-next] selftests: tc-testing: cover failed changes that must not commit
Date: Sun, 20 Dec 2026 12:05:48 -0500
Message-ID: <SER-FTDC.v4.r0.20261220115540-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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
Rebased standalone on current net-next after the series' fixes were merged;
the only change is resolving the fq_pie.json append conflict with the
per-flow class stats case (83c0): the 244e case now follows 83c0. The test
cases themselves are unchanged.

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
index 15b2667285eb..9c51f9db0754 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -67,5 +67,20 @@
             "$TC qdisc del dev $DUMMY handle 1: root",
             "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
         ]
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

