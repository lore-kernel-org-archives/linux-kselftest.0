Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119236;
	b=QOnIJz66E8FSg/+4HwSoJKcFfn9hZmReSz645dVfXIEYjCWwr3rV7vtAkrX3sCwv0bQG
	 3kH/rzs5znsqTrU2q7lnBmyOlVbL+Dt6i8JNyOh1AlUgzOxMHTNGKiObc13wqWgRc0GdJ
	 Q2W6+c+WbD2r52cb63zhD9e9L/R8y6vCvA9/UrjmuRK2l7eBEMgYF6erltJO02tquyJqB
	 wAEr94j96wXWFNsdwVwM+BYgcw/JEEn988KvD7YCSK1ecG4MfJubnTF0HXITeiE1N5StP
	 r6u7dt4+/OF4VXqpYudYUwhOGeeCZ4QhtNeqrnJNDhP+SRt6Z+yGClDN79+CDJjD2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119236;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tWPEf5K9fX6PiJhQYqM3REIp7tXu9y/qc1LgIxPUXEY=;
	b=M91LBycqAwJkLSJk6RRvml2ElpW5pwmDmNouKs+800rmJ9ADHpm3pFTmJTnP4lxGN3r4
	 NDxRaJOKK4BEoHgPjXu8IAqWEMsyZXW/ixOEQN7xd6v5CEX99VthBMwGSC4upUavz/g+a
	 nseLagZ1hr4o0sNujtFuwi2wdSDHDYhRvAT+eUnd4qH+OXMZ7zyLS5euaKxhtMP/ik1M0
	 I8oTSagIX+XPHUXX229sdWWx+uQl+FIxqXzUXltIeBUsfR/tPbx5IT3nCMfYycBcvgVDX
	 7WCTPK+RYGBN5SG6ZVbfowJREp3yo8zhO54vqBU2kifm6dpikQNQg+gCNZp25R2HnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="NRCUwR/w";
	arc=none smtp.remote-ip=203.205.221.247
Received: from out203-205-221-247.mail.qq.com (out203-205-221-247.mail.qq.com [203.205.221.247])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817F2606A31F;
	Thu, 24 Dec 2026 13:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=NRCUwR/w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798119232;
	bh=tWPEf5K9fX6PiJhQYqM3REIp7tXu9y/qc1LgIxPUXEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NRCUwR/w9iocVW2feXiO5l6dBmcyLCnYzVoRPTA7isOE9ngQFIXqVuStD+++l7NyU
	 PITuDv2uKJWamZiKHXQRNdwoZ5xImZAA8BjUBv6qdK4TxQ53xZ1peFQDo7+q/hq7U/
	 RJUPnycqMLp7q59mkBAdKVNHWmbZZgKp+GsY22KY=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 86A0DAA8; Thu, 24 Dec 2026 21:33:42 +0800
X-QQ-mid: xmsmtpt1798119226ten3vamc9
Message-ID: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
X-QQ-XMAILINFO: Nx/PGs2VhQDGGwyf7txOBOHT9icr1Pxbf9XvTRBU8RDWaFBKcxeEchyHRWSCKw
	 SghPJP0nLHx/b3yNTnwjl++X57uizcRxXT23XA4ST+FO7QAdY0hKa+NZlKBY7+RZaIDgWyyFQHLU
	 jXbUaQprIxuU2U9/1UcWGbuPUzdInAXeqPYbaE3fJ2XFHzgYfFIAXaJpZba3HgMzKhOpGpodHVb5
	 LoOZhUEp9Vz/OUQw4hA4b5VEf2qlseg5uGU2TqB9xU9scaAlxlXO5Jo6AZqon3QHjeZZnga+XWH4
	 ICnJ5eTTSsusksVKJhpmiJWnHWh7qZUhjNkyE6GgnslZnhYx4mUCn7GM3HgsYor6LR7YiNSTbbdz
	 +Fa1YNt0WmYhjiiaV+05W+e4FjNzni62AOnfosAOtZJuCrjZdUtZUdN/l35t0PoN++TDiv7ZwTze
	 +4HCJzlF6b9CQIZKp4qz9xB6qVV+bOcUTupioRaZaPgnjAOv4YvAs/u58vxg5ucHazgnMRk7o3Xx
	 uLCkvD3tLDKg/8n20MTJLjGGOH59Uo8w2vwineH9LXVTgLqHzrsTwVkIakkbWFt4FkF4eZVjljEJ
	 fvoG/+OL84T7glASgu8zIynd8XKNetSCmZbtvce1YbdVSA9C9bgsLSXTYKdPMhYM8zpW1tN1F3uZ
	 4s7OAV2mJPL5bS2uEb5++9QvLB/mNYLZNnhtH/cvSTup5Lnti6XGn7Z8T+eAtbolgi5PkIAgK+F4
	 47wrwF8+P8EwDR8m0lHvl8ftca/86TLk8nrbDeRjDnZEVd/bNdFWNBLLiyMwpPNct0y76fZFGCO/
	 dllpx3jM3P4Oz3Zwld/bwIwtMXkZETdczpgdz1rqYGvG5GxD88/mDqAXqcw51jeTgLtQSU4RI/2E
	 gtF1DWJO1yUcQQ+BCken9Mm0ecfteTg9SE1pMBH1VT7OnhqCCprfT6Lo/cuu52D6ugKC54iZ3GY/
	 Pr0FY9G7Yf1VY3G5jQiWFJzpXDQV9tvfcjj/X2YqOZbJAdOMJHZDj4bdgtZhyhj+b5GtXQQBipRn
	 5/oeRCjs5BAcuswEsN5PDh0LbgCblxLESJbPyPkT8uNitfkLHs2EYlEemz16Rt1wpv6gwT1RSs23
	 nFslQohI3BoT80CAVhds71b9u1h0VSO/KzSCxNUnayHMyj7syFfTYsiIPk5YHRnNhiM6W75bv/r3
	 9BhxWHpaK7GFuPSMoGJROoJoaf7on9vTE56hXf8UBacQrzMeQEnT1P6/aYg5WNv/U8H6Y=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: pikaball <pikaball@foxmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	pikaball <pikaball@foxmail.com>
Subject: [PATCH net v2 2/2] selftests: tc-testing: add qfq reentrant qlen_notify tests
Date: Thu, 24 Dec 2026 21:33:48 +0800
X-OQ-MSGID: <20261224133348.1838ddb6-2-pikaball@foxmail.com>
In-Reply-To: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Add two tdc regression tests (7e31 and 7e32) to qfq.json covering
synchronous reentrant qfq_qlen_notify() triggered when a child qdisc
(netem delay feeding a zero-limit pfifo) drops its last packet during
qfq_peek_skb():

- 7e31: one remaining active aggregate (triggers NULL pointer
  dereference in qfq_dequeue() on unpatched kernels).
- 7e32: multiple remaining active aggregates (strands an unlinked
  aggregate and triggers a LIST_POISON2 GPF in qfq_deactivate_agg()
  when deleting the stranded class's child qdisc on unpatched kernels).

Verified in QEMU (KASAN + CONFIG_DEBUG_NET) with tdc.py: both cases
reproduce their respective panics before patch 1/2 and pass alongside
the existing non-scapy qfq.json tests after patch 1/2.

Signed-off-by: pikaball <pikaball@foxmail.com>
---
 .../tc-testing/tc-tests/qdiscs/qfq.json       | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
index c956439..ecc34fe 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
@@ -276,5 +276,77 @@
         "teardown": [
             "$TC qdisc del dev $DUMMY handle 1: root qfq"
         ]
+    },
+    {
+        "id": "7e31",
+        "name": "QFQ dequeue handles reentrant qlen_notify with one remaining aggregate",
+        "category": [
+            "qdisc",
+            "qfq"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY handle 1: root qfq",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 qfq weight 100 maxpkt 512",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 qfq weight 1 maxpkt 1000",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 200ms",
+            "$TC qdisc add dev $DUMMY parent 10:1 handle 11: pfifo limit 0",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 10000ms",
+            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.1/32 classid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.2/32 classid 1:2",
+            "ping -c 1 -W 1 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 1:2",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
+        "matchPattern": "qdisc pfifo 11: parent 10:1 limit 0p\\s+Sent 0 bytes 0 pkt \\(dropped 1,",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
+    },
+    {
+        "id": "7e32",
+        "name": "QFQ dequeue handles reentrant qlen_notify with multiple remaining aggregates",
+        "category": [
+            "qdisc",
+            "qfq"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY handle 1: root qfq",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 qfq weight 100 maxpkt 512",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 qfq weight 1 maxpkt 1000",
+            "$TC class add dev $DUMMY parent 1: classid 1:3 qfq weight 1 maxpkt 2000",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 200ms",
+            "$TC qdisc add dev $DUMMY parent 10:1 handle 11: pfifo limit 0",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 10000ms",
+            "$TC qdisc add dev $DUMMY parent 1:3 handle 30: netem delay 10000ms",
+            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.1/32 classid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.2/32 classid 1:2",
+            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.3/32 classid 1:3",
+            "ping -c 1 -W 1 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 10.10.11.3 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 1:2",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
+        "matchPattern": "qdisc pfifo 11: parent 10:1 limit 0p\\s+Sent 0 bytes 0 pkt \\(dropped 1,",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.56.1

