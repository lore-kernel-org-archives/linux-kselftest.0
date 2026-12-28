Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468104;
	b=MA5Yqxb+lq4e57/jbIQeWrp9p1fYwu4WCJgiPBmC5cF0QJ7a3cwCldHkrYHzUc+br3FW
	 kKsPhMprVsdYq2RecVvYnI/UY3WqajwXnj+BRZ6fKoaEYIK5+SZPf72Ys2LRqvNeQSWPX
	 U4dYkKNfmX9V4EDHOPpbFnqf0n8Hros/XrCBoQ4JZlZkEUOuOyxWr/Hrea3S8RQ1TKcBv
	 g2mbCsa7DDRJ8kF0qxtnC5hYqSP9I1EDavXjirjAC6Cfut8LS4Xp7O2mTV0esE2qcYgaC
	 LJ5JYS4yFFQ7ZRE5BpMbZk/lC9o29ixA8F0PrIMpJhW3ww3VQ2It7nBz68rVx+Xt+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468104;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cg4am89o0QLYlsXwaTCLsiC20dp9dg/b6yyzfl9X6KQ=;
	b=4wuM271WnduW+3FuuLlRYUwEL+x9qFr5/fX+fwcZdQTaJixbEsNG8XTl/y1w8grzoiEc
	 vPZ+1aold4qx5nqry2PHwGlhEury2o7crHAX6gW7z6uzeJN4Feav403QUNn3EeFBNdxKS
	 9V4ArUoY3g51e97H+p40J2i5Ew1D/WRVI7uok/OQuXx6koDcK4mDCDp8HmF2WWuriBsE3
	 t/A35OHfZFBSWHC3JOFDEIZ6XZRxe+O/m3vD67CzwJuW4Q0vypo63VdHeuLY8OUjwPjdL
	 JY+I5yc+IzUVoJrmr5zCo0xn8YUyzuDxCL3rDb8Vz8SY25zscUXAtNmK0E7duBLNmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dzUP2mOc;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B960606A69B;
	Mon, 28 Dec 2026 14:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B960606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dzUP2mOc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798468091;
	bh=Cg4am89o0QLYlsXwaTCLsiC20dp9dg/b6yyzfl9X6KQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dzUP2mOcRbibOk0AaxsbZ4pmwJldfX7kdwlvFO9gOwSxroaD3vfBfiWjeojzX1s+y
	 BqA8fYnugpU4jG5NiP0lMQJ0gbJZa7g+2TAi8CmIxfn0QlL0WnzHRjYBLGZiTqS5Y4
	 avhcxEZw5zt2KkbVnlcigKls8JX5JSYwqfSHUPz0=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 70098CB8; Mon, 28 Dec 2026 22:28:00 +0800
X-QQ-mid: xmsmtpt1798468086tncnvuqdr
Message-ID: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
X-QQ-XMAILINFO: MHPSk0Zlz70HrPgZ9EA4e0FgbkPLqabuEIFT7ypvRY0e/pTJeKGiPV1m4hOTGk
	 aiYuRDPH6KTac+88Q/HLRkq/GC0h7rDJLdZvpnt1KnlJAeRnqF1yx4DECQqSBQ2yYaTAN5in0Ane
	 46uj0FgQTGtmX9hUfwSGoDIyp3GbaSdREOg7Iiso9HbtFlyJh8XrpHv8KGGVxV+A2k14L79aWs8H
	 cqamowEb6uCdALF96OjcDtodwCTnURDDtP/bvb2UdfyBpQWmU0H+8N0fHdvNWB0ls7kT8BcO/MSn
	 UYnR/WD03W/FPRh6EQVqydST9ONNxLVotToO01Y+LoSfX7La2yGLjc5jbRd5V/ObD27WUiUCsiPG
	 9yn0Zz1nDOv9F4BAV8y89RR9GflwBA4z+z1RINOuSGCiuJ+ksiJ9Ax4yJ+lTI5BiAloVYKj8xxb2
	 +uUjHck7+bjDU2fUYgxDq2uaOsIHGBaqAKee05XIjT//IhMtU16XNfkonl1rEXDnPo05SZF+9KLS
	 /kqiegDY8HC1+fkSH1fLGSpjVo0WOLEAR0R+q3OK/sEaKQv8J042IXK3jgWgHG8UTpQtCiqEjkNK
	 tbiuwdng/0nUMF8Rqw62Fl6Y3FRoiCumL0lSbJLG5XcgW+bIBNjOwkzn7HHhhzXR9AXaEkzNwfg7
	 Qq8yQbr4WymU/X3P2S7G+FSiTQFdX8oPemFiCWr/HWb1Wgw1640T9ehr4P10mt+aNzeQ4VBJlsFQ
	 B6bCvx+qekA2jWgSycINM8z1RbCIEy98deYw/d/IROY/a+toW6x+AG3SN030syZzbvhfFprfyyCd
	 LorcOzXt6UwZarWCkm1jZQBSgIioBFh4PqCzQc97zb6psbLq9JEnfBkGawTFHf0TvUipipUKysS4
	 wQdlgJDh2sNVleZCGKLd46buANQhsHOVYV5O4G17Cz8aY26zBMpRa2jV2RQAOD1RQWklQLWJ6kcA
	 NmnrZ02fZcU8u+lX2rdRXrYrljdMue7spyUUgnzyYXRF+pKRQphjjbKw7n+c8YDR5B0LMc68ei8c
	 QSJ29NBbuvV1qaX6C2Nl6mjzBOj17JNHjOwrj6kUBipRAZRMhlI94UKUwZibkWcLFpwvEc/GytTr
	 xcmmkXZs/U270VCHv4GMKU8dmV4v3qQACSa0NoF20lvP+c0Kl86Bs36GhtJVBFb+nQQEwNldTnno
	 JZrdqOS3E6neH0Bw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Hao Chen <pikaball@foxmail.com>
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
	Hao Chen <pikaball@foxmail.com>
Subject: [PATCH net v3 2/2] selftests: tc-testing: add qfq reentrant qlen_notify tests
Date: Mon, 28 Dec 2026 22:28:08 +0800
X-OQ-MSGID: <20261228142808.f59e5e88-2-pikaball@foxmail.com>
In-Reply-To: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com>
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com>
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

Add tdc regression tests to qfq.json for synchronous qfq_qlen_notify()
reentrancy during qfq_dequeue():

- 7e31: drop-on-peek in qfq_peek_skb() with one remaining aggregate.
- 7e32: drop-on-peek in qfq_peek_skb() with multiple remaining
  aggregates.
- 7e33: nested qfq where inner agg_dequeue()'s qdisc_peek_len() drops a
  trailing oversized packet.

Signed-off-by: Hao Chen <pikaball@foxmail.com>
---
Changes in v3:
- Add tdc case 7e33 covering the nested-qfq agg_dequeue() drop-on-peek
  path; omitted Victor Nogueira's v2 Reviewed-by tag because a new test
  case was added.
- Assert peer backlog / drop preconditions in setup across 7e31-7e33
  (Sashiko review on v2).
- Use real name for Author and Signed-off-by (Jakub Kicinski).

 .../tc-testing/tc-tests/qdiscs/qfq.json       | 118 ++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
index c956439..4785b10 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
@@ -276,5 +276,123 @@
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
+            "$TC -s qdisc show dev $DUMMY | grep -A 3 'qdisc netem 20:' | grep -q 'backlog [1-9]'",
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
+            "$TC -s qdisc show dev $DUMMY | grep -A 3 'qdisc netem 20:' | grep -q 'backlog [1-9]'",
+            "$TC -s qdisc show dev $DUMMY | grep -A 3 'qdisc netem 30:' | grep -q 'backlog [1-9]'",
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
+        "id": "7e33",
+        "name": "Nested QFQ agg_dequeue preserves outer active state on inner drop-on-peek",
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
+            "$TC qdisc add dev $DUMMY root handle 1: tbf rate 400bit burst 1600b limit 20000",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 2: qfq",
+            "$TC class add dev $DUMMY parent 2: classid 2:1 qfq weight 1 maxpkt 1514",
+            "$TC class add dev $DUMMY parent 2: classid 2:2 qfq weight 100 maxpkt 1514",
+            "$TC qdisc add dev $DUMMY parent 2:1 handle 3: qfq",
+            "$TC class add dev $DUMMY parent 3: classid 3:1 qfq weight 1 maxpkt 1514",
+            "$TC qdisc add dev $DUMMY parent 3:1 handle 4: netem delay 100ms",
+            "$TC qdisc add dev $DUMMY parent 4:1 handle 5: bfifo limit 1100",
+            "$TC filter add dev $DUMMY parent 2: protocol ip flower dst_ip 10.10.11.1/32 classid 2:1",
+            "$TC filter add dev $DUMMY parent 2: protocol ip flower dst_ip 10.10.11.2/32 classid 2:2",
+            "$TC filter add dev $DUMMY parent 3: protocol ip flower dst_ip 10.10.11.1/32 classid 3:1",
+            "ping -c 1 -W 1 -s 1458 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 -s 1458 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 -s 958 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 -s 958 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
+            "ping -c 1 -W 1 -s 1158 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true",
+            "$TC qdisc change dev $DUMMY root handle 1: tbf rate 400bit burst 2600b limit 20000",
+            "ping -c 1 -W 1 -s 22 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",
+            "$TC -s qdisc show dev $DUMMY | grep -A 2 'qdisc bfifo 5:' | grep -q 'dropped 1,'"
+        ],
+        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 2:1",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
+        "matchPattern": "qdisc qfq 2: parent 1:1",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.98.0

