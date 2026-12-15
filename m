Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360953;
	b=Ug5DMMwLCP6hTPuz9KBmfi1MQ+T+teW1s6XXXvNGo5ll1d4nHhvPBXfnsDwknlXlXBhm
	 QcfQQ2oym4eS+ttD6H/Hyuv+lOg5tu0Mh1yfjW+jobgXaoKWp3TDP1g/9dLyGoHqlzqWs
	 J8gisf28ClM2vSByabPmY0FX9aWb1SOEvjIQ52cQfZt3kU5Ht4Gv/K6HuTkDDermvh58O
	 YUTRDqcTUdEKOyGV5TCDQBpbQSVJabdJzK2sa4P/XxFGgcm3oR9bBY9JCDniBeKJAUi+z
	 ZDMDa4rJhW6DR7gU5MiHPSJOxU10JVa8NgnxHyqKyWicEp0QyZVb4S/XLjqoNeRMvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
	b=PAvTQ1KcB0EUy1cAm9g4TQeT/P3xpn1NXte7EfDNEMj/YkncjbPmdsBwxpOUCURUP32n
	 XiwJcWIeeNVuNePOZJF6g2rX9C09AR2eUfkeliGesD8wEh2u47XB1NsJO+4UHbKA0eR2x
	 tNq6/9TTDWgHk9LxIVUDpWgx98S+G/+8m38SKr/A/WKnC3Tuzd/ie7dvSEk83rrXo639I
	 HzYMcL2WZbkbvs8SMJuSCtcMhnVguWrwHC3TTXRThqOYXuaf4lV72vExGoCvvtnXV1iIm
	 mC8gUc5/JEA5nUjMueH2U3PP0HkSQ43RWqzqWOSlZnxnzuTvMjw+XIBCJt/V7JRaN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jydGe5gY;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F52606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jydGe5gY
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so559201a91.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360953; x=1797965753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
        b=jydGe5gY7ESHZb9nXnF0wkuvAb19fqA8wbPGZAJR73cve8QJ34mxMiuhuqCBEFW0P6
         XrakSHLOF1eIhGvz5DTrMuIVZ8p35mCw/lznaqtkt3HfeaJ0p485rkmNhQp3xJ/xb0mn
         Cmws6jLPPGg54o8bhGRlFRsira1IqZxytKKYvsyvkGIkCxnpRGLSQUSyV9liKtJ/90/W
         0KVGKpnP57oyO3Rj1uk7uje9dD8CJzGa16OAER4xYkQiEMqQouaiTXFD9HqL8XhkoQGN
         +hnCqXLU1waItSzdb82bvI8rISqV4pnXYPGxNPK7al0ndnbm42xMLrmraWcD0im1LDgD
         0+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360953; x=1797965753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRBx87VFdFNwoLhc1okmbiG81dI83escDGGrnv2kzdA=;
        b=iH06V5mXcp7ZtcweBYmXuoYTWQaZ4rnux93rZNnJ0NHOr7pJSnUNnSCLm8fAQQOIuU
         Xj9QA/wDGg7lG3Ge6BdA6aalEW2N2nZ5Sju0FSX4LkNL07Ky3b/gmEC6L7BNYQ0u5O3j
         dd8vOPaHdxXrvw0M8Gp1EaBuZ0U4FvRME2RlkrN5WWgoymLFztnOYkav4fqLXklbWwHL
         ndzq+cPXCdL1RYDzT8Bep+RcrGWimqNazrUNzBrDD2Aa6HWHQ6ypNpbKK+OWLTzcd3FV
         3laXKmNTXIf6aecpwRNg5/QDfoKBVTsSp3jZn64yHxhG1mA0h60BY1z0rT/KBgDmzJdW
         I60Q==
X-Forwarded-Encrypted: i=1; AL+hErHB0uRVFwEclX2qlUDtISCz+A8RaTbeLItcQByKbRmAX9M8fdNPaTVzS8eLiDk6m4mQBcNIawH8oSElxeZF6E4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEizlKG5tL7W0Xfb6IcVXz1GLrI0QMcX24E/3Uxx5wHnvncOgyW
	uSOf6Vn+MiEpCg3lPfasZUu6wCkMQG3ejMqFudcUMbY4sfzgDZJhPtzo
X-Gm-Gg: AZFdTZfdjcT8unl2S7KtV/YkcW/BPUe1s3pQBAeyYWRPOZR6msqLbSWwzJWp6QNHF+n
	KH3+iYeMRN0Ndcs/SlAHTfKP8tKNYsQbewdrULKC7lWrEOeYxcViY77pis+Y6kOXjnNSd7m9fCs
	FlxWRggyuc+zAvLeAsnXIEURFdV/SaJ6xzVjBWa+wpaCiFd5JHyDSyqEeB+NJH461Vhg2wgz6fY
	9g8cAXoC0M9pnivvSUPyc7pEfepLN1/8u7BdQAMBVc30AbupBD8Hi8wUkO1cpMns8F8gOKHAQoX
	OQ91XkFdx0YqADr4Ph5i2Fu4zl4IK5FlMqxBVj8x3eSjFVqr93B5LkU0pz8b1AABEuy8XsI3BTm
	R1wtIG34hPD9d9FrhN9sebCkTF9bLK74bisyV8hVCX8anmEAshU5AAArsz9If9ffk5NZMzoO6tf
	CJcncuXd4J+9VsQ/ty4WDKeXJcUi2aHBfCjEcurbAXqJdPC+17Ul2tIKrb54YNBsykQK0LDcglj
	AmdzAK+qWYkGcVEYVxJx/u+9y2iBvzlw6FkEhy5G2IlUeyf/HevMb1nwycHWNZhMizkyWnHJeJh
	0qHQ6G08gn14tbrILVAokS8me5nOTC21wVKocRKfr2ByJpoIsNNCc84TuYnSfwN46ZRqK7XFzPQ
	rox8h4SUv0ByaCQh3loPFvWA/Dcg=
X-Received: by 2002:a17:90b:3ecd:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b945f06f5emr348645a91.27.1797360952655;
        Tue, 15 Dec 2026 10:55:52 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:52 -0800 (PST)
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
Subject: [PATCH net-next v12 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Wed, 16 Dec 2026 00:24:34 +0530
Message-Id: <20261215185434.389210-5-hemendranaik@gmail.com>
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

Add the tc-fq-pie-cl-stats header for fq_pie per flow (class) stats in
Documentation/netlink/specs/tc.yaml with its five fields:
- prob
- delay
- deficit
- avg-dq-rate
- dq-rate-estimating

Extend the tc-fq-pie-xstats fixed header with the type discriminator
and the per-flow class_stats fields that follow the nine legacy
__u32 qdisc counters in struct tc_fq_pie_xstats.

Update the tc-pie-xstats delay, avg_dq_rate member comments to show
units as microseconds, bytes/second respectively.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 Documentation/netlink/specs/tc.yaml | 57 +++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 11 deletions(-)

diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
index b6ccc645b0e3..1f25222750dd 100644
--- a/Documentation/netlink/specs/tc.yaml
+++ b/Documentation/netlink/specs/tc.yaml
@@ -894,6 +894,32 @@ definitions:
         name: memory-limit
         type: u32
         doc: Memory limit in bytes
+  -
+    name: tc-fq-pie-cl-stats
+    type: struct
+    members:
+      -
+        name: prob
+        type: u64
+        doc: Current drop probability of the flow, scaled as an unsigned
+              64-bit fixed-point fraction over [0, U64_MAX] (class dumps only)
+      -
+        name: delay
+        type: u32
+        doc: Current queue delay of the flow in microseconds (class dumps only)
+      -
+        name: deficit
+        type: s32
+        doc: Number of remaining byte credits (class dumps only)
+      -
+        name: avg-dq-rate
+        type: u32
+        doc: Current average dq_rate in bytes/second,saturated at
+              U32_MAX (class dumps only)
+      -
+        name: dq-rate-estimating
+        type: u32
+        doc: Is avg-dq-rate being calculated? (class dumps only)
   -
     name: tc-fq-pie-xstats
     type: struct
@@ -901,39 +927,48 @@ definitions:
       -
         name: packets-in
         type: u32
-        doc: Total number of packets enqueued
+        doc: Total number of packets enqueued (qdisc dumps only)
       -
         name: dropped
         type: u32
-        doc: Packets dropped due to fq_pie_action
+        doc: Packets dropped due to fq_pie_action (qdisc dumps only)
       -
         name: overlimit
         type: u32
-        doc: Dropped due to lack of space in queue
+        doc: Dropped due to lack of space in queue (qdisc dumps only)
       -
         name: overmemory
         type: u32
-        doc: Dropped due to lack of memory in queue
+        doc: Dropped due to lack of memory in queue (qdisc dumps only)
       -
         name: ecn-mark
         type: u32
-        doc: Packets marked with ECN
+        doc: Packets marked with ECN (qdisc dumps only)
       -
         name: new-flow-count
         type: u32
-        doc: Count of new flows created by packets
+        doc: Count of new flows created by packets (qdisc dumps only)
       -
         name: new-flows-len
         type: u32
-        doc: Count of flows in new list
+        doc: Count of flows in new list (qdisc dumps only)
       -
         name: old-flows-len
         type: u32
-        doc: Count of flows in old list
+        doc: Count of flows in old list (qdisc dumps only)
       -
         name: memory-usage
         type: u32
-        doc: Total memory across all queues
+        doc: Total memory across all queues (qdisc dumps only)
+      -
+        name: type
+        type: u32
+        doc: TCA_FQ_PIE_XSTATS_QDISC (0) or TCA_FQ_PIE_XSTATS_CLASS (1)
+      -
+        name: class-stats
+        type: binary
+        struct: tc-fq-pie-cl-stats
+        doc: Class statistics of a particular flow (invoked via tc class show)
   -
     name: tc-fq-qd-stats
     type: struct
@@ -1032,11 +1067,11 @@ definitions:
       -
         name: delay
         type: u32
-        doc: Current delay in ms
+        doc: Current delay in microseconds
       -
         name: avg-dq-rate
         type: u32
-        doc: Current average dq rate in bits/pie-time
+        doc: Current average dq rate in bytes/second
       -
         name: dq-rate-estimating
         type: u32
-- 
2.34.1

