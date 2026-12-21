Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857745;
	b=OsOORN51DiIrtcCPXQUfbLAzkuRa2riv/io/rFJfpDQtC3hbSN8R5YF5BMqfKq756mNq
	 Crse6FeQlFPDXveMfp/9GfMMYCMXK7mua6Gc9YV6Cirwgomxr/lNv271nfYmkMHKkFwHK
	 4PiA6baWWPxBzWhCGILeQh5TD8PSY9K6Db66kCtdwK+RWAdTKTdN1UW2vnR/tublNl8sz
	 nHOBRKTCxXWvZg7qA2ZAApQ3SPJm/gT/NWA5wAruTpRRQpDAz890IwCGfWhQH7eryR+sd
	 6C4UiculVqFhy2hFRrJOg0hHJlLZdpEMx1CsFOG9ZdOo+upqVWgJtoHHq4aqzXNbHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
	b=enqE2V0yXVWgxv30b6KuDTJXsqCF5EmBZ+pLM9ilrljSunmTQK20oG0x2GBuilciD/oM
	 ShXrLQx91CjYDfBWHDon2cw8y8lbDHOdBthUfnrXDckr7K8ZagE24rJhCwo9hNR1GfJ8A
	 zpzKDlVboPP61F95YUcx8yAlvRzSXAXzUx/UgKxnjvBY4NiZZ4lOQkHcI1BdVlnFdMojF
	 Z8iHqp5U94F1e/CDK/r/GVRRoyeAmSGMImuG8/chYHokeBnFFROg3CS+g1eZmHOBi3GoO
	 w+09HdppPQ2Bj3RyBmzuu5ZTaHBqWVByRwHmfHbeADy5+dQ4qNN8rbZCQMWSskiPXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XrpwuJp3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BBF606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BBF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XrpwuJp3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso7133834c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857744; x=1798462544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
        b=XrpwuJp3phmL38P5NbArKoRMLWfzwQeBsMOCi/XbPX/m0zYCKHjZOtvSOA/0yjdvh4
         VcFZzWQamLkmRvYBtoJtQgspIYR/zbac1CNdOWNXAX1VWqodd2FHiJvBDakqycrZUWk1
         YwGrdjFO2LUTrgBW18rGLzPUtDrdbueyzoCn4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857744; x=1798462544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
        b=cG2IQdOuCqeIOuC5O1rHeAZ2e5j1pNzAC7d+05LA2JDRFQKi5ow7gFxdh00JQVaVu+
         otHRaBH8bhn6jakUIoDGbtj81G2RHa031B0VVqY7iBz7xmsC3RK5ZV3eNQzB/WAa9ya0
         a7+b6dHAGCWOOk7KMiOThNvtXipmFgpFCqb9zfSWf/CCM+SuaNTcKMpOALNEIAYuTQfO
         EbMv8qNShoJ/gQL4Z8RSfG519lFkfRuKDSctitAtIoEqBEyzd286xpPQ4Q19QE/+mC8I
         TOyNAsENmadcNUn5tykL0qNbqmAfqkmbra+fX3OGVDk111xgOavhtpWOzzhjbL6KByj8
         C+Bg==
X-Forwarded-Encrypted: i=1; AL+hErGo4cbXXPq0QSICy0UjRONTwTqQsypQmkbqP7b+Yu1Df4OfmRJF5mAyT4fqbgeBncDGStbhZwXef0h0H4fx0KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD8v1gdSh8JevYt5BG/32OZ9XMV4TDfCbuJwa5rueTySz6tTVg
	6CBMQTAp8U80w1oxx+RVe1x80blZNjEq8oa7tVE5QSgE1EE+iYPcB9s1j8zNhkPXQQ==
X-Gm-Gg: AZFdTZdgOvC8Uo++HrEvVIr5y7Mg1AYR2YdXCGIYd72gc+0NBxfdCD2yYpOkyvK54ca
	FtOs8YNq1DKfRPRoBNTgt72z7rEX2fQ5fNvUyvPbGqv/pjypq86KtmyerfI7O+bHoE9HMGfZtis
	dzZjeznlmMIgqtDZAiFVVT9ba6rA+xnTQcq+O3jnjb5f4K51CE3k/yF4ak72bCzy1FcrS3bsmsc
	oe2ZeMzuWjiAhgv76VQPOESoirv91+1tRxBlt+JWaVGcF0hj/AoTF1tWxpLecem9P2glEE4ESUC
	NkhII8b4u1apEVP73wsD8FBEZr/50e7z/VsfpOhV/wmRgHOwGvw16aBClFZ5iQIMUD0Sv2NLNKH
	3tW2Wrq8gK1y4ilkSSpuM23K6lHIRxKOftVgaszEBV1jKfegwyV4zn6OgQQ9yVxsTL+88arws1f
	afsU1fZyshmkTM0F5Dfy8vnkRrxHp+UMXgPrwCP+1UCzNAKrd3CAnTulpLe+bjvFvsFhH4S933d
	cPgOVjh5pdAXAgIHl/1amc3dNGrIJbzkd+JJoNCotJDRpVLhmT7f4W7If/V5inkfsrySOGFqflS
	IbgOk6/M45YHzrNKypUq13eNi+7fIeJnpuCOKGhOKq3WvlC7w5m8JrNed2jsRJOHmIeUzuzjptZ
	tsw==
X-Received: by 2002:a05:701a:6953:20b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1c1498d647dmr7605407c88.3.1797857743575;
        Mon, 21 Dec 2026 04:55:43 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:43 -0800 (PST)
From: Victor Nogueira <victor@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	sashiko-bot <sashiko-bot@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v5 6/6] selftests: tc-testing: pin the DRR deficit refill semantics
Date: Mon, 21 Dec 2026 09:55:16 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-6@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
References: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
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

Add tests that check the DRR deficit refill, so a change to the refill
loop can't silently alter the result.

The cases:
- 3f3e: one class sends a 1514-byte packet at quantum 256; the deficit
  ends at 22.
- 57a1: two DRR classes with 1514- and 514-byte packets at quantum 256;
  the 514-byte packet goes first, and the deficits end at 1024 and 254.
  The case also pins the NULL-peek stop in drr_dequeue(): class 1:2
  stays at the head with its second packet and the class behind it is
  not served.
- 6b1d: the same as 3f3e under a size table that inflates the packet to
  the 1 MiB clamp (QDISC_PKT_LEN_MAX); at quantum 300 the refill takes
  3495 one-quantum refills and the deficit ends at 224. The result
  depends on the clamp from commit 8f735d64382d ("net/sched: bound
  qdisc_pkt_len to prevent qdisc soft lockup"); without it the deficit
  would end at 210.
- d8e1: two active classes with quanta 300 and 500 both hold a 1 MiB
  packet; the bulk scan must use the smallest per-class round count, so
  class 1:2 is served with deficit 424 while class 1:1 stays at 629700.

The cases wait for the first packet to be served instead of racing a
fixed sleep, and assert backlog, qlen and the per-class deficits from the
text stats. Each takes a netem child, which peeks NULL until its delay
expires, so they log the usual "non-work-conserving?" warning. They all
pass with and without the previous patches.

Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v4 -> v5:
- wait for the first packet with a bounded poll instead of a fixed sleep;
  assert backlog/qlen and the per-class deficits from the text stats.
- 6b1d uses quantum 300 (deficit 224) and states the 1 MiB clamp
  dependency (3495 refills); 57a1 asserts deficits 1024 and 254 and the
  NULL-peek stop; add d8e1 for two classes with different quanta.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 .../tc-testing/tc-tests/qdiscs/drr.json       | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
index 2b61d8d79bde..367a9643bf42 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
@@ -86,5 +86,127 @@
         "teardown": [
             "$TC qdisc del dev $DUMMY root"
         ]
+    },
+    {
+        "id": "3f3e",
+        "name": "DRR deficit after refilling a 1514-byte packet at quantum 256",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true",
+            "sleep 2",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 22b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'backlog|deficit'",
+        "matchPattern": "backlog 1514b 1p requeues 0\\s+deficit 22b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "57a1",
+        "name": "DRR serves the class that fits its deficit first",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 4s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 4s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1",
+            "sleep 2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 254b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'class drr|backlog|deficit'",
+        "matchPattern": "class drr 1:1 root leaf 10: quantum 256b\\s+backlog 3028b 2p requeues 0\\s+deficit 1Kb\\s+class drr 1:2 root leaf 20: quantum 256b\\s+backlog 514b 1p requeues 0\\s+deficit 254b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "6b1d",
+        "name": "DRR bulk refill keeps the deficit of a stab-inflated packet",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: stab mtu 2048 tsize 0 overhead 1048576 drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 300",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true",
+            "sleep 2",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 224b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'backlog|deficit'",
+        "matchPattern": "backlog 1Mb 1p requeues 0\\s+deficit 224b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "d8e1",
+        "name": "DRR bulk refill uses the smallest per-class quantum rounds",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: stab mtu 2048 tsize 0 overhead 1048576 drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 300",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 drr quantum 500",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 4s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 4s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*1472,('10.10.11.11',2222))\" >/dev/null 2>&1",
+            "sleep 2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*1472,('10.10.11.11',2222))\" >/dev/null 2>&1"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 424b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'class drr|backlog|deficit'",
+        "matchPattern": "class drr 1:1 root leaf 10: quantum 300b\\s+backlog 2Mb 2p requeues 0\\s+deficit 629700b\\s+class drr 1:2 root leaf 20: quantum 500b\\s+backlog 1Mb 1p requeues 0\\s+deficit 424b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
     }
 ]
-- 
2.43.0

