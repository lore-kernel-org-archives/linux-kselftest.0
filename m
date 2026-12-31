Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704635;
	b=lhPEOUo6MH4dB0NpyNjxeI4YhcUDo1rs2i+IecH/6iGbUVMcWW1nExVU/dKouqF5aKgf
	 oALo4fPs0uiP/Uibs/N2n8bDtJxCTGu1jHaKQyPFtd4bJqz51vELnU8NLt+PLmI29jAO5
	 ucwwLqTBdDWUPmehkUAZDyAC9/wuoGY59c28Cr8cudj/cDIfalAyFfV0/4j+09dHD2Sz+
	 1wLUNkrtutPktVlcd3rMyTdT+xvSPYr5PyVF6T9g8nJBVyNLpYT1xbKwsGXzCR9FaZhIu
	 mPcgrWIi1qJRaK0tpXcQag4LfcItNqW4CcNNHKWy2UHJxvF3S0yf/7S1Y1RmwNIn3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
	b=rDfbvCfVzXOc6sCBXDCiy6mBTzOSXUOks1IMNPyB8WS/4GcHY2qHQlbDAziRzcZ0jPKi
	 bbM0Ibt78T/vk4WM2fxQYlmk5ZhCoMnnrTMDph9iyM4vcbF/hagQcDL2NEQ/4Rvdc7s8M
	 dP1UamRLi4IRq2fKnk9cMDGcwRWG9STaoqQKsTJCVH9LajCm6LIkHYqhGcTFHGP/gCS/+
	 Fx1tReyf+tce4lAiZRcFy1+h/JDEVzNTNK9jmYfPMQq8Wh6GJzRVRwp9DQgoMIi709kIC
	 YJx0PV1KW+8nMPWbj+IXMHIkij5gYcQ4lDCNrLSBMJ4iveKSl6enStudbG6tjYwaUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrAMzc5v;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5BD606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 08:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrAMzc5v
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1e1a25c75d3so1267173c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 00:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704634; x=1799309434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
        b=jrAMzc5vcatxMZxegLEUsz+4MNlbcEgltib2zdTZvDadx0g5yCnFbc+PTVfZgSzsJG
         9My04zHojpzxDqQOHeLhBGLxbfhNs9y8mLtLEPqlA59PYJohc7jSmfihfoBsKK2sP0Q4
         Wk3zcU5FK92cqBbTiEmTBjmff7rkdjv1CHe03HKV0rwocQENLGNBZLWtMYLU+fPlLcoa
         QmwNSSqy2MnxISnYwoRahhsVBy7+RGMS5swOknXhRzccM5ktAQcGwmtvvs5C9f/XH6MQ
         ALDQB1utcaknZAI7EK0jiAntwJKoSebldWSUuRMpPBB3TDkG0la/yTyXPzfdYt+1vLXn
         bEwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704634; x=1799309434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
        b=CkAZp2J5+t2VsEFDAS68+pF3Mtc4tN4eZ9mx20BcHXD29cHPukIAxbYqMF/aNoJiYb
         2QQeN1g6ZUC8WLf4HNsG+KZQ+jizmh7QxvxlBY+lOKKFZqW+JMiaMvr+5qce2qL76unE
         HiCmq0jJdvpMWois/BoCrt1og512xOPExTr7Q8c8YBRqIOAG2Ek0i7xOMZqg0DcIE+Gt
         qHW2GVgayeFCBnDjSLxxmmBeZPk/Jlb1P/z+1xAs6f+Cg7IqEpwPvPkp0kCLjue8y332
         TTL4+a8Y6UR+snlJLKW7FT9zWBPsnjHI1Jfgo8Vsl7OTb6cTI3UOgVC1iJk8wA2Tgwv1
         /waQ==
X-Forwarded-Encrypted: i=1; AL+hErE6S06WyV677EI6WmvJehwU/uYgYt4YL9my/q6a0WZgMRoDyv8OYdY1iUtUPzKctmgjlWTmAIG0JzIiXUgOUCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKE8SrsCq/mmPfCBovCnJyIR9LuTESb4jDUHALGtS/wkhPUpI
	/OszMwBIyBTLr7WIv/bq5ZDttQgidC2h1sdPgBM4iqFRsk4//VlqkFex
X-Gm-Gg: AZFdTZf5Qr0TMvOnN8JGG4rQdLGqRt0tAKSep3dFDyXdQT6ZFKAFnLgBtURWY8UUwOO
	7aquGOD6lB0GFNOPF7bH2AbHba32wNXDz7rUI2iMNZmXEr89ZHs7FL4000Z8kn9YwfJY2aWUsgq
	B8xvTeJwtqZSmwm05tkJ6D2hLLXWowfBGxRsTOmlK3jlfoklpACeAHQdsE6+hJqhIYP1DvheXyU
	DeVweI5JCHgcoP+4rTw7KM6ijMWanwHNsjmMUJGmLJsIEtrhuGDlxq/htOSsNllX47MIkTWG8Qy
	S8Fk+iBB0ezNTA/Uxwp5y2bCvErP+RhbzyLgef4cD5SPdQphp8BN7M9Rvw8DvFOSf3JCYPkjWHN
	qIGqIgKWD4ZulJGxcKdI/uwURJnpVkDXHEH0qsqua+hY+qoaCubhUjGDZ/bJTMEqgKaLmUfYDNr
	Jcu+J5gRFa3376UAn/9B3BtwT8sG3dqlXezWb+tPk2JguHntv8Ai+hxKlPd7wn9SMgw5UYoJ2zf
	5SYLbccx7Tm1KmqWJjbP+CpmTRpdMZz+A/pyp9YsLG/tToeVjxuBxsAPuVHhhEZ8VOqhZPbluo5
	Im40MO/R6kyetnv0u4tm5yFwaAryMCOMyOt52GegeSB9wkI20kDJ7rURp2dCGHDrk+5ucWZIsyS
	pHDo9cjncXnIFF/9tsjByyq74JEiWpxk=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr39407839eec.22.1798704634000;
        Thu, 31 Dec 2026 00:10:34 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:33 -0800 (PST)
From: Mohammed Sohail <mohd.sohail.biz@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: net: Check IPv6 echo replies after local lookup in a VRF
Date: Thu, 31 Dec 2026 13:39:51 +0530
Message-ID: <20261231080951.172391-3-mohd.sohail.biz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
References: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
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

The existing VRF test expects a ping to the address on lo to fail
because the VRF has an unreachable default route. Keep that check.

Add a higher priority rule for just that address so the request
reaches the local stack. Only the VRF has a route back to the sender.
Check that the ping succeeds and remove the rule before continuing.

The new case failed before the fix and passed afterwards in an
isolated User-Mode Linux test.

Signed-off-by: Mohammed Sohail <mohd.sohail.biz@gmail.com>
---
 tools/testing/selftests/net/fcnal-test.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/net/fcnal-test.sh b/tools/testing/selftests/net/fcnal-test.sh
index 7d51fdcc8fda..715867ebcf89 100755
--- a/tools/testing/selftests/net/fcnal-test.sh
+++ b/tools/testing/selftests/net/fcnal-test.sh
@@ -2441,6 +2441,14 @@ ipv6_ping_vrf()
 	run_cmd_nsb ${ping6} -c1 -w1 ${a}
 	log_test_addr ${a} $? 1 "ping in"
 
+	# Allow local delivery before the VRF's unreachable default route.
+	# The echo reply still needs the VRF route back to ns-B.
+	setup_cmd ip -6 rule add pref 100 to ${a} lookup local
+	log_start
+	run_cmd_nsb ${ping6} -c1 -w1 ${a}
+	log_test_addr ${a} $? 0 "ping in, local lookup before VRF"
+	setup_cmd ip -6 rule del pref 100 to ${a} lookup local
+
 	#
 	# local traffic, local address
 	#
