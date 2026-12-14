Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263983;
	b=5cIuIH7isYX7S4fqOK6PTFVnYKaNrEPH0ylNuyq76QExjb20e1WyyfKrsFUWbCH8E0EX
	 zHEfOeM3wmrJ2b3bDdV/n1j++cu2jJ80eefMMwFEwj5pLaExcdJBGhcvRrhj2hGd4Ez9J
	 kk0qK8wnvOEQu3qrS0vZWA1vM5hSYUFMxtO8aqnYMLbX9XcIZ8PEY0+hh/EDtbytEUG2Q
	 qYLRFcc0iPc+gi7kzR7gjLUAdnWXMZY9i8GqulATiFaBExkdrpwM1mSriTBK4q5KJrwqm
	 rwnwdW9rSES3l7XqeqUA7dEceqbbuXzDSKIu4kLxlYkUNjnYcB1F9eU2yXoro+M2W8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
	b=qbeUwW5QYoqV92zTrPDgm4yk28fDB99r3hJkJCezySzsNwFJ7MREXPPNWY6jaAIbBwTq
	 Y7T3jxAccydm5ZiFchXI79bG0YdvrYvXWVy+ZyUKFIAEOWCtYyPot48NVluR0c/+hyXcp
	 bfy1mh/UG7mgIt6H8nWQrgZMEEhLqfUIB6OWclHR/MeJ909ROhElfbz80zHDCrp14CYRa
	 zHB+aTqtjUOYHLUE7YIRvPugT9nW1+VpIdlo/nmHWEwc7p4sN0jNy/jBj8aQanLmqKPo2
	 zQwuEUflbKqotp2vr1yU5dsZoprfvdbgo33+wCtWtnAJ0ksrH/IlxfOPTVvwdVZd7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lEsmZjUY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A1E606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A1E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lEsmZjUY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so4960445c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 07:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263982; x=1797868782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
        b=lEsmZjUYKjjSy0njG9NRHjPvNI76XNWUaWL+ULGbWevWVmmkmv/ywQXkmpRmjc8RFx
         LoNuL2XJa3lPxiMdHMqK4chPgdX22KE8njJCb+1izLJdmtZWTN2/Gn0dPVdQH2+McNlx
         6TK53Pa2tfw4gahVeBzpBsNVi3tGofdnAyC/8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263982; x=1797868782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
        b=cWLmSKcfYWn+FKi/dwpzNndh7ShxBJ0aXLvSAfyr1SMsFye3OOabVzKBNpV3V4k1kG
         ACthxXkbyjM1g/Z4ugm+Pl80FWW1Zk6bS0scdbOTIEmZ3KBFP1lp/bUc/I//AzhzeEwC
         Xky9kXBl8QeH78ty4lQKuX8xnOvRCX8euYqncpCBTeLAxMp/9hp0vYCPSCtc5qHL+NBy
         AUh+PANs8rwMiSM5F1IestkCdcFCSbV2NtZdWQSNNGApmIZ0y2cz95o9Gl/FJsi/6wMr
         TRwBFndXWYNGnbgnDAPp/qDbUHs1vleDJqiTWKZyfG5Tmtmxx08chLs2ZZUZYSi7kH/e
         d9Ew==
X-Forwarded-Encrypted: i=1; AL+hErFl0E4JSt62fPkX6sXtM7UQs7S0d0IAQX/Lxomo1KNudfJ4y7m1b5u9hy+zpRvEs2mdMnRReJq7sLuPM+tYehU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kquqK7RNvOoAoO5B+8V8oAxI4zKeVkrgL9IaPi1Mblecy8N/e
	T1n3woadkNaRaSSpEmcupH7lq631ww7JMaycqAmU5I6Xgzw/ywVdcZY0pShIvm5wVg==
X-Gm-Gg: AZFdTZfXMszwGIMaloEETvsBxJJAMU3MwfwVYsY9iOubAuXL1oHry5GVv6mQGJ9mADi
	H/5HNC5AZv1XnwaChpDx8AsUcZ5hW86wkwb+pqeqnhLxj7+VImPLGytxrUdksiVb9FolToTkbKE
	K3Mz69wW14mBKLi9a+aWePMkCbZuYVWXc8ob0FdALK9l4w5cRN3HFtP6YaO+5FJPC7A36pANv71
	KgwvNRySaeb/T6/t9QTeM/09KZVm17I/Jy+xbLBnQhttMZk9LVAZsfLG0zrod8MO/Z17BA7SfiX
	qVLIQsIsbPJnlpJ59AvcsFt5ZpkSqr67iA6fOb8qNx66n+LLNSDZ3lcWFTE7z6qCd47wveTZkkX
	85Be7XIFO8Sda+O3at9eaIbnoGOS4j2QAEN05HZ2afNM9/7pY7LnSbG5QTzAXGpLZtRCBmD9CJK
	2+F5INpX9STmu3pHqWiarezuP7Hs08cvrD3xgCCAw4BxmpcORQwOpORhhk0EDqpKrzV70JhYtVT
	TgactPS47v6FC+gKMpo4JAZZaaD1tyKybiFYEE7dRJm4QKc5EL3hIRbxoEXHsmmw2neP1mMioT/
	Ij/VH6UnY3PRa3bIEZXkPXHGKoZFg6bzs3GnxMGitr4D/CTmNjpkUgPIteDgRuSATdvRGf+K+S5
	Mrg==
X-Received: by 2002:a05:701a:cc1e:20b0:1b5:bcec:8fa8 with SMTP id a92af1059eb24-1b621b772f2mr5457100c88.23.1797263981970;
        Mon, 14 Dec 2026 07:59:41 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:41 -0800 (PST)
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
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 6/6] selftests: tc-testing: pin the DRR deficit refill semantics
Date: Mon, 14 Dec 2026 12:59:17 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-6@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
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
loop can't silently alter the result. All three run on a DRR class
quantum of 256.

The cases:
- 3f3e: one class sends a 1514-byte packet; the deficit ends at 22.
- 57a1: two DRR classes with 1514- and 514-byte packets; the 514-byte
  packet goes first.
- 6b1d: the same as 3f3e under a size table that inflates the packet to
  1 MiB, so the refill takes 4096 rounds; the deficit ends at 0, which
  is where both the one-quantum loop and the bulk pass land.

All three take a netem child, which peeks NULL until its delay expires,
so they log the usual "non-work-conserving?" warning. They all pass with
and without the previous patches.

Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v3 -> v4:
- the drr cases 3f3e and 57a1 are kept as they were; the ets cases go
  with the ets change.
- new case 6b1d: the 3f3e arithmetic under a size table that inflates the
  packet to 1 MiB, so the refill needs 4096 rounds; the deficit ends at
  0 for the one-quantum loop and the bulk pass alike.

 .../tc-testing/tc-tests/qdiscs/drr.json       | 109 ++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
index 2b61d8d79bde..215baa86fdcf 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
@@ -86,5 +86,114 @@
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
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 2s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 2 -s 1472 -i 1 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "deficit 22b",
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
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &",
+            "sleep 1",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -j -s class show dev $DUMMY",
+        "matchJSON": [
+            {
+                "class": "drr",
+                "handle": "1:1",
+                "root": true,
+                "stats": {
+                    "bytes": 0,
+                    "packets": 0,
+                    "backlog": 3028,
+                    "qlen": 2
+                }
+            },
+            {
+                "class": "drr",
+                "handle": "1:2",
+                "root": true,
+                "stats": {
+                    "bytes": 514,
+                    "packets": 1,
+                    "backlog": 514,
+                    "qlen": 1
+                }
+            }
+        ],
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
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 2s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 2 -s 1472 -i 1 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "deficit 0b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
     }
 ]
-- 
2.43.0

