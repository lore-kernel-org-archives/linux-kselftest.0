Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999368;
	b=OsqyHm4Zwzpgk6foLFeUCG8bt13b5q8bBVG69JOnOBRkdxJEmbcVuBVATBv/ApGZtPMQ
	 Y5YMXQKPzDifKMMuxihpVBNVEOB82XzA8P3XU3L5IVD4ScWHOQUVbMvqE1A3uLJKFl9gv
	 i6NGt6B4iWygy8PetLjRCuplxa45fRtPFhCZQiJzqWAmS5p9pcU8Vi9LIohL0+PHbBenT
	 NEUevj9skCLRZu4YGJKxBypbVH3TB4bBDKvfrVfvBRlCQcQsoTFx4FaBDweXt7JTkqPJ6
	 JJYNdN8nnx3y7HaWuB3mp57Ml+dtSi84BDqjM7iOtIXFywv4hJW7lBFXM/iMIlqwE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
	b=ZyDL2ewVkSdpryL4bAzRklpdSSbq/98QX2X1HkIRfD/v9kAr4L4ElW6nXorLbovfSPk7
	 zD80XjbndhmRjPwgqgPa7m+aTtFJi7xfNsQcoORO8s/g737s8nxgCVSts3CIpTsdzJBpr
	 H8PKlWxAoXgLBxiKg9JsNSbj+iCyXzom9npltivqGB5UUfdZ/vDFw8mx4RQCcKqfjaCs7
	 1SF1lhPMsmdHvXI/dS+Fq0XOjyhMBTBkfWN+/lLZc/FnKABO4DvZKtpnQ1bls1fSoSNP8
	 sAIqIXKw0T+dX19yPTPo5AGxmeYuSNt6AT5e0q67UKfoGcDXL2u+vWAvzlb4YLO/qzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXX4xgnB;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF55606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXX4xgnB
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so14523683eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 16:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999367; x=1796604167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
        b=jXX4xgnBgaBeorHl0okM5XlRa/hpKumKFggsSuh3I+0WRvSdSd8lO836COBNoKX1ym
         aE3MGX8gFMQ44lZfTK/h2YFj3OINbF50D9opbHXiQZFr/ovW29386VbzEkodUzTjPxSA
         hv5VxRTViBKIHkS1TNrdi6EUFcLSpKYwtzRv+tY8jhdHDBWJ1YB/Kozx67OSgy4WTgR2
         giSDp2fvvYuWrzRoJQhQH4sYMwTqBtv279j4Tn//rZJ2YtkH7e+Vqv1UxBUfjDWrQowO
         kS+xhhH8PTPtukutIHMRo6iDbipbmEgg4mE5hG4rzg1h5UhnPL0RjkYWJBOj5wTbK2Xv
         8rcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999367; x=1796604167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
        b=tX2LiTwyExdxhlHJqsZ7vRZE5u7a9NviMyg+SuQTGOG1YanXVO7IM98a1wq+R6OADD
         6Nt8BcSSVoyg7fle7ROjQ09uRReLgS5N/I3RVx9VlwIK/+M5zk8KQmJSylCqujdYfb0o
         74ggWFde4HMbkcbdmcOoj1cZPrrdfhdjL3EsSuATorTWYAxfrqfkIU0Fv4N7UlsLkZuG
         TnqPf5VH3V3b5pR5XYRQjdXRS33MaJtXYpVeZclDhpVW/8FYnCR495iGbpkCTolmWq6W
         m5Y5SyZjlTFs5P5IP9RkOuc58w6Jg23BMMVyeoWjO4sohDEnxhwKtsOUxAD9S2Lah7lC
         oaBg==
X-Forwarded-Encrypted: i=1; AL+hErHIpRy0iu0jcmQjQ+Sldk44Jpw0qWp/xm62flJa8LbwD87D6Kyk0kIesMQ45ZfAIx1bM3dOGg5VZEs/5gyQ0sQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j458P51vE7bWo3t6cNr60z/k9mhUQiXpDOBucSfTcDpJlZBrm
	eZQ0ATpn/GpVn0KuXxe1Wdpez2/cdzQsqcpLukQ3aX9Nr9Wevne1zDSO
X-Gm-Gg: AZFdTZfc+afqDNI5JbRmz2sperYN8X3jHmiQgQ5SM1VfgL85RpfadZJm2CPl/Qpop1L
	VOPL5kjVYDlDPDc/CWIhpLuC6/P5gtm8cGjD5M0+Y73x4HOq+eAqCprUld/ttl1Yag82tZPtpoB
	ChXK1h+05oLJgzLE1qHnS1kmGob1Qzj/+4BDx4duU74e55QjQXEcjd8jUd0KV/0xr6ri/k+e/41
	oC/qOlmzWW5rHgxVo2JrhoFXzD+eYsCIvJeoWQFEeXOqWjNDZXQuXbi8xzp3vtG8eOpveqp8Xik
	asZqimClFgIS47YUB17llGBhL9Yml12KYSU1oWOEZBwOJevZ1RS+KdlWVVY4xnkJPTA7pMWH4SX
	O0Vv0FOi9snm3MzvXQqVCpjEo4mNWMhz2/87HB5fHh4ld9/HcUTTD72A8zTOmTjNoG+DqJgyFKL
	Suyi4iqYEvBESVb5A9AxAgX7Np1MsHvfr90qf3KBvuZMfZ4bcx5w0y7Ef7viCF6IcZoqn6VU2oF
	uWwuAdwaB4Vsd3bjdwYfmi4N4s+DsmRXAu02ok+Cd2RRdbPNKQqHkrKN0Dc/jAfpFCA6xVCKnKR
	rWkOzwcJ79pwu7q+vOn34ZaOrOaGNbPBAvdQqBz57pYK/yp3YW1hZKMf13hNCW9GxYt0ytp0YAl
	UgP+W3CmFO5Vs72SWpzlbxYlQFb3oIE3krNOmPcin6xniAw==
X-Received: by 2002:a05:7300:f0c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-386068880f5mr33028046eec.18.1795999366887;
        Sun, 29 Nov 2026 16:42:46 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:46 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 3/3] selftests: tc-testing: check the echoed matchall and cgroup add
Date: Sun, 29 Nov 2026 16:42:41 -0800
Message-ID: <20261130004241.4025907-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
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

Add a matchall and a cgroup filter with "tc -echo" and check that the
echoed notification carries the filter handle. Both tests fail without
the previous two patches.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 .../tc-testing/tc-tests/filters/cgroup.json   | 22 +++++++++++++++++++
 .../tc-testing/tc-tests/filters/matchall.json | 22 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json b/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
index 35c9a7dbe1c4..9bbbb6b08e2d 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
@@ -1232,5 +1232,27 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 ingress"
         ]
+    },
+    {
+        "id": "b9d4",
+        "name": "Add cgroup filter and check the echoed notification",
+        "category": [
+            "filter",
+            "cgroup"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress"
+        ],
+        "cmdUnderTest": "bash -c '$TC -echo filter add dev $DUMMY parent ffff: handle 0x7 prio 1 protocol ip cgroup action ok | grep \"cgroup.*handle 0x7\"'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DUMMY ingress",
+        "matchPattern": "cgroup.*handle 0x7",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
index 6b3eea401fc8..c4689cb62f3e 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
@@ -574,5 +574,27 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 clsact"
         ]
+    },
+    {
+        "id": "e3c7",
+        "name": "Add ingress matchall filter and check the echoed notification",
+        "category": [
+            "filter",
+            "matchall"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress"
+        ],
+        "cmdUnderTest": "bash -c '$TC -echo filter add dev $DUMMY parent ffff: handle 0x7 prio 1 protocol ip matchall action ok | grep \"matchall.*handle 0x7\"'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DUMMY ingress",
+        "matchPattern": "matchall.*handle 0x7",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
     }
 ]
-- 
2.56.0

