Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555477;
	b=I8mJMk2GnmD40ypS/Rwx9xoTfePaxG52B3ZRkSqgzGUj2YKdRg6sinWx4g/bTp4Jmoaq
	 w1SP2a7cGn17USVIB/z/6zKV5Dqy6jG5CffDQ0DP/0Tf2Sbi+skhXL76OUhRJgWiIA/Ql
	 tK+5214oXzWswoighspLVGCE+BsGc9e4lpNPFdvK5puDPCl6Kcb5YFkpI+dPYEKFMLlHa
	 yzg5qpAbUpEZIngo19iAE+qmyj6mDg4W0qxqw1aAAVTssak4InUb84DgUPyv7cuFfwEAy
	 UmQxjGK0GGrFj4zNYsadcqSoIENywJLdSOv2Ubgaqvbqso647ALImB7P5U8B+d5h5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555477;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RZ2WhtC545aev6R5s/yHftr0bu/4WAMv97cA9AfxRh8=;
	b=zjywKmES3E+fD0JsIm4/48CQcTSu5Sc+5UsxQed7AXWs1gL6llR5iw37pXpx9Ev6VSkU
	 vKEqapzs0E8SlkBrbrvfOEag1clslykDn/akF5ZhZo0E1BHoMY+4AA6mqrQjAuBzdeuRM
	 ZaVLXXzPk9a8XPqfqh7xViiZ8OgVGNfeeTlIA09rKdAqISgz6es9XVcAHaICFsPhpOs4D
	 SBcJ28TM+aV3goTjSE/9yTPlPyLv6lCiC76ucENQnYv4lt9X/0/EyY/WJMNTpndLLeGlH
	 7cuNfGeHKQnO554C1aQAqnQAAicmF/rb9lzPWhx8IsMoSfY4wsXeDo47f/0kiCsZj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Yk3va6Fr;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03595606A685;
	Tue, 29 Dec 2026 14:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03595606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Yk3va6Fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798555470;
	bh=RZ2WhtC545aev6R5s/yHftr0bu/4WAMv97cA9AfxRh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yk3va6FrPCVS5HTuKrvglnfYbZk/hMql5yuJvlVsYVLyUxlnzNSD4LP5mfVneI0ZK
	 0E6RM3Oyrg6r+GUlgIaOWzIA3LvDlIezBBUtTxel23kA37i6DHlqdmaXC3AV+wTe0C
	 5MlRqOh8vXUCMdAN9uqABBBYnjTc8j/Zans16GCY=
Received: from [192.168.3.119] ([2406:280:1003:cdea::a7f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B13918C2; Tue, 29 Dec 2026 22:44:19 +0800
X-QQ-mid: xmsmtpt1798555464to2swi8w1
Message-ID: <tencent_D6DD9AEF93ABF2ACCA68B54E475B848BE70A@qq.com>
X-QQ-XMAILINFO: Of6M23+h/X9Y2GdbRU0+v61r02t0Zbo2Yf06U5Fcq1gP4FUT+qN6KEek/Wndzf
	 QoSeS0QiQ2HXDOXlio7+kHeQ1jJKBiwwm/UrsG+j+wC34m0Ft7n0F4c2LsscXFJgLXCEooo+Pnqk
	 7VhNmVglVzq1T+aS74eG5sPzwfOv4fIT4X4/2F2ncRM3pXlgwDo7wLSGNhcuVvj0GUibAPHNqmS7
	 EqnSQSaH1PanqK67MVzJMI1ufn08DAbF+2L1ItijAqI6Zi0/MaX2wEXGlhOMSSXL25+l378YNi9Y
	 GHn89bXucRQ4sXK+/Q44LNtKkAqIYn234jV39Qxw0tPPZ2aRArrsIon+oUQ8Urpp/nbyTSQDXe7u
	 cE3RH6fiZD7MXarMNpIkTgAFO+y+bqFZ/re0v8NCx+H+N9j1xjX7pSzwQ+vRKKpefdpIPuXz1llS
	 nYNPkMZjDfA1wVm875vltDozyTy3yk4venAynADaAw80OfOJGpJq9104Xn03vSVo69zIf/GoXR50
	 9rDBP71TekiKmFqMB6XO4+UJo5iiIvjcz7qBplrQvJ6oLcFS4e0JWIenFmWNJhgn0eBJPru7sL00
	 ho4/BbcNGxyKwnM6weMbFi+8woKRTcLPJKbEPMYQWJZx3T5dxPP9hmtYh7iZqV4540ItO0ahJ1mH
	 idR37cXrQJHmz0tidtJyC/xinF6bJu/pMQP+OBR61amjXVPzED4cZaJL1+ORrJmW+N4/g+rqUmm8
	 UzRFcJuNVZdN5LlOcrZW4lbmbvyPtM4/nmqRJpPm0qdCq6iIsgE/u/pSmToXEqo/ely3F3JgucnE
	 z3OFbVQ9SfhahGW/+rhhQBszHFc9bb0AGRp8Ajg/3v6+5jx6yFF84bC7liePgfQGpuloezw0juZp
	 ZvL6ruZmL6ZbXFuh1c2o1HdZyHrm7/g7hnUdyykXmfsgUH9kyvLdYG77ohrmQMtyisDNhRwtvdgv
	 eZu9krMQ9cs44P+NTzt+EnBDBS5vYs5zhvWLH9sIeQ+LJjrs2sWP/z2XNPacyntB+HZ3vQrz2pAs
	 ftvFfzrfyiYWGgWU4nnXqLaj/gWda2WtMUmOYcI7SLhwiKqjOlXd4B6Dj1XCdMjv4HzU/Jg72aJe
	 8qtufAwPVU1kV/upLy9GC3ltlDX6n+oRELVepVqnocj8YmoGJBchkQRffcdg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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
Subject: [PATCH net v4 2/2] selftests: tc-testing: add qfq reentrant qlen_notify tests
Date: Tue, 29 Dec 2026 22:44:26 +0800
X-OQ-MSGID: <20261229144426.6f9090f2-2-pikaball@foxmail.com>
In-Reply-To: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com>
References: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com>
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
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
---
Changes in v4:
- Add Victor Nogueira's Reviewed-by tag (no code changes since v3).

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

