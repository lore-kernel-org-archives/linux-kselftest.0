Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890300;
	b=Sa7iafOoP5wegh7LeX0s2PNvy1aLdmtaywwPWqz95hyetwEXhXWqAtly27IZiTQP85kV
	 2XWjYj+z3q0ygO9Dn77wYJYdMz/+Xek1JUUs0+Fk10JLp9joHs4lJaAaR6+T8zNtSghSd
	 xKVzoJEvDeb3OQsA/9Vn9TS9s9UguVCB0Ka9eORgITJaMh8H+v3YJe0xJnc9q9tnxJDOW
	 H+fVEIIlDYMdl2/6kV1viW9QtLkf6Hg5llcxWwutzrH1O9j4K8UAlpvlFZe4dLktEqKxl
	 AAGTgzW9QxSnBmvJrowhRkRyYHEo5OxL4dGpAgj9O4Fjs8umKPDd6yoWZwfagXFFNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
	b=3vBJIK/G0aU9Z8uj07A408VcOcbufcZGu4cSyXEyB3j1xvP80xhZ4AxUhinlzaVt6MZP
	 C7vMsUDGiQfgV+XyQ0P0JF2N7IFC15XcXD77qgIfA+pIw5gHObcBnm0/ae+D0mXAPHffA
	 +zuTfXM0aF7o/CGtr39K2wSmKC27Kj/wKlJvhEv8YZbDzLH/VbuJ5ZdpRjhQKIRYMiUBR
	 WsHbGOWkj3WAEb6wX0Hpaf0CJO44Fzt9KrVuHEMJU/u1lFSfkDNvXT/Vs4Be0csVQMEU1
	 JjoZXEZwNdSvw4Z6nCYcmbuU+NYcYAwIq5tTdY2P4aErX1GkrvyfJ5VVu4r+rYPkj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="el/4CRZd";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8589D606A338
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8589D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=el/4CRZd
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f01145a64bso549958e0c.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890299; x=1797495099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=el/4CRZdr7sfeQlGv8p8SwiuUcKH/T+PihziglOlfUi3wDlKUMZtNKMRgexob/CNOg
         lfIfckwyGpb75oBmjnmQ4IeYHwqIlv6vJu4vvc4yyBqrTTIO4yGQ8hvNkw6vBD64Dv6r
         3C2sSj1QlbpN7bORutZEvMa/fuY7chDw581MY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890299; x=1797495099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=ExGlHAQ4vAwXV6uLxeb4Xn8cHtghSD9wkRYCb1O4jYDK42GNKRe59NqGQWV642KolZ
         ksewUkwYnZmcuvlWtfNTj71ldTEB9SjnF5TAG9SyB2wn/Ex1wkpabyYHp+etyVrRocf9
         FrmNMLzIPHnNe0V1YhZ22YnnXNIioqyvLsOBOOIDbsA8ZRdivhn7uO3gVKG5D2MvV641
         CNYNreUNzDu2UUwRIkTE3MJDPPhj1qm8pQK6qKP0qj/yeAn3ZDUAA+6vT4/vszs6jKKz
         RgjxGN2XuHcdFOfQybmfnws7ME2xMmEtEQaKJEaSlPr3U1IMX+DKpuMhrlKd4cF8euTU
         x/uw==
X-Forwarded-Encrypted: i=1; AL+hErEph8il4IlQSMK62q9tRSkYLuXqqTu338ITEh0gMwXplWYGMG/ZtnGgY17CkfXSZEMQTGd7l2E8DDS+tuvKr5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE8V0zsG01rKTlxyY3G/SotbQjkiG6vm0j2iUqnWyijiHI4Pkh
	gqUyFxJfKn6KwrKVV0yaPf15FHAGz/FJr+GZJpj/pPFWJFFz3LYGxK8aAW+70AbS9w==
X-Gm-Gg: AZFdTZfBUluG0YUeTpVU947l87yCWr9YQHUX6liLHX60N84iLwqFvh5sFuimwLWyG4G
	1M0nnbWr44OmbPNdtSg1ZSfb9NRtJaHoXNeEiJ9YvU2/pduW540ZaWtDvkpKrdHsJutU9KV4aBO
	CghD8jMs865dTdkL46o+BZU6LamdQAyXcX+jLs2fp+sGu7k2Z1/i83udFjflGiOup35KSse89la
	A1HATKKVU0zNQiLblnvKflIs3+Fg4otjFa+fNJhZxxkcUZd5/2Q+N/oN5X3hxYxvmnP6+DJYyg1
	y8onmS+RXo4YyAZ9vl7z6j3U5NBDZVmwcp/yyrYgqyM/vtKnh21PrPYadTYCQWT/DI7Rz5Eiy+G
	DgdnglVyUkctIgqV2sqhLtGXNlHC0JzdmVvzpGML2WMr/6j6w3nurmS2y9PKZtJaMeym5F3WJdf
	Dp8mgltok7VuQr49yqHI0uXoMpOnqOYJWA36ceeW/XebZY96kak/GOmaaA8/O7aOldZgYD6eGET
	9RgqKVcqGF/Zw19HT4WHPLm2iv+cnr5xS8XdYuSBSp4TG7+cqCXDDJlA65TPnoDwBH3MdDc3erY
	/h4/bw3mXtetrsO0iXD7UsP63578WCfNfgrmdqdar2Pn/bIpXs0fZHWz1G91XuxsKT4XS0ziB6t
	h95WnTneReGyNUPR0EkLUjXNuZfD0vRzptQ2eMCIev07c4ROxpp3F0c2F/vRDxVOakk0fn1riul
	gFQTq5NG/EapfW678cmwiyY6DgohPG8LRKLVlpy15kWBcx4V9jH4CgnQGQPICuyR4=
X-Received: by 2002:a05:6123:132:b0:5f0:3894:f59d with SMTP id 71dfb90a1353d-5f0532f21e9mr2381185e0c.21.1796890299504;
        Thu, 10 Dec 2026 00:11:39 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:38 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	victor@mojatatu.com
Subject: [PATCH net-next 8/8] selftests: tc-testing: cover failed changes that must not commit
Date: Thu, 10 Dec 2026 03:11:03 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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

