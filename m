Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008965;
	b=oX6k+Ji763vbogb73ZgnlJVxHGaIiKVtAaerJhf8Gs6iMyX7phwV0afE0k166fBGStJH
	 S9MJnOrAC+Ip20U1rlXF8Uce2SZdyp+zBXo+RB2vwX1jMJbj7HHWgVD/6HpmJtIG8Bqe3
	 pzRqCQfjX5TueFLHEkjAf/IqAfNEqFPcbRUXe4grV42blmcrAXme9XkATOQJOEv+8rU7y
	 sE/KBLk6n2ZSnz831hXVb1U0qOnXUnunefsuMjwfpiFu/5MyBo97rvVgQY/UNCQxZ6FCU
	 /Obr4bBldXHtcxYn4gHJM7l0jyyMmYLGo6x3ZLVf4bHGinsrk/YRurtblcPeGMq2M2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008965;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=425f7ZU5yrykCgQBJ18T/D83EGyk2ko81rj0pMzWsYI=;
	b=5jYZBdN1CPScHddPwR+504u1lcyou0qiQF8tyymMA6a18pv9NPYAdW4vCGQcsNm9A6OH
	 iWCQ9Ww7tR5oIdVaqhRrgu2Lb2AGdw8EPZ3vGXxRs/uZANVwS3fChKsazWktiOwHJa9eo
	 rjLRMEDEPOCNiSK0uO5NnKD2MCMsjMnvHLIdmwxHhzuCTSYhqAtBdmTsU1JEZ4PD1lKr9
	 3qZAEqavfhZap8zQEv83m/1pa4NHpu36XzA+TxpgYa07qfuF31+vdbAKneVl0VJgc9BDc
	 bUU56SxcLmXTtiwvOucUuzd4MAQIrkuyqZK26KuuxwDFDVBCzn0NxY9m/by8D4RffvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWCJx7zL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E88606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 17:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWCJx7zL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797008964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=425f7ZU5yrykCgQBJ18T/D83EGyk2ko81rj0pMzWsYI=;
	b=EWCJx7zLpJZPVk/JzGT8nYPc+6suILVJj8e7J/dueUI/h9kZ5oqAFbEpQFfUaCZfascAwu
	5u/hRv56nVdNGQ9kbCdeGARa08wotvAO+orR6qmjQ0ac8qzGm13/vg/Yxdy776OYOdnpev
	VQ0xA3zVERh7P0ZaniNYAfWT05LRyvI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-508-Y0Oc7nr6OQavDGo53OrcoA-1; Fri,
 11 Dec 2026 17:09:13 +0000
X-MC-Unique: Y0Oc7nr6OQavDGo53OrcoA-1
X-Mimecast-MFC-AGG-ID: Y0Oc7nr6OQavDGo53OrcoA_1797008952
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 237E118004E2;
	Fri, 11 Dec 2026 17:09:12 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 607F930002D7;
	Fri, 11 Dec 2026 17:09:09 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	Stella Stamou <sstamou@redhat.com>
Subject: [PATCH net-next] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Fri, 11 Dec 2026 18:07:58 +0100
Message-ID: <20261211170758.91995-1-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by adding:
ip netns delete "${NS}"
at the end of the script.

Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
 tools/testing/selftests/net/nat6to4.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..e0e10a8a7e42 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protocol ip \
 
 ip netns exec "${NS}" \
    bash -c 'echo 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789abc | socat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=1'
+
+ip netns delete "${NS}"
-- 
2.56.1

