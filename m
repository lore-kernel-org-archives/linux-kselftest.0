Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332553;
	b=haNEOzwyHl2QrhwwV44G9mP4JnoRpLT3t5KS8D0ARKOI2Y/r2wuCxUoYyflACNgYWoRd
	 whm9+02HBWoUCpXi30OGk6AwfhlDa3+eVASsFZdr2IRkoldzH+k7bc17dQfBNFYkop7qZ
	 tZSu6WwrfUGwjdZIX+TdDZ/nx8IwpXRcbwRQ3DzH426rjCjc4ReT/VLEmhhoGe0PC4Ceb
	 gK/dph4aDERhmYCHltgHFGtDQzdxZVzhDw5vRzrvT1KV+J54YZwRXkcrZvsWGbN80LHN7
	 MbICDRt4cXGn653edVrBKcheItsznvtKiyYaOaXoTAZhsp6avSNsiYrpyDtdX8/tCgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332553;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=5FnditLidcon2mDALPydG8IpI0qBDTbn+k0DUxCJx5Y=;
	b=acxIEWlmSSr+qQmJ5RM4RhymO3zlVeVTJhwZw28OmlIqp9R3LY+ZVYcN2dYH9pJUsGD8
	 FInUFKHy/4ctiiKWq1pfIopOk49g1qZyx5iB/M5CxG97tgcn54IWTsiUWz3eMGb8cpfwg
	 zpK/bLGzvDNQj1zfiCXy/9TVSy3/eZjWf225Mi8tplsKPH+3C3XnkRz6dnspSUNBAx1EF
	 uNkPBvzTtUc3LrcVg2c4qjrxR/IF1SwmtvoKAKEQ8f/qE7joEAPeXuR2PwEc0RtZic/oD
	 VdW28iY9PBrI3KrkeaRnslCKcfqDJGq447o+kDmGpwoCuaPMFd0ncbkSkMc0G2bvyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G1PeJQwT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58DB606A32D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G1PeJQwT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5FnditLidcon2mDALPydG8IpI0qBDTbn+k0DUxCJx5Y=;
	b=G1PeJQwTEaKvP4Zh6VKF9Z9fxTP+XMncwjuebckbv6h6Kk/dJVRqnKvAjRvnxSy7QHZvtR
	jK7/P8IkmaeahsUZ+OqZoeQ4cifRvLjsl28H+H+4qYADxjZgsJeOEcMZovlWh8+9wWPLwc
	hzur3RIi0tBP1zkCzf63TQOfVMnPhdc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-313-iBMFzI9TPKK8NyQVRhuZTQ-1; Tue,
 15 Dec 2026 11:02:26 +0000
X-MC-Unique: iBMFzI9TPKK8NyQVRhuZTQ-1
X-Mimecast-MFC-AGG-ID: iBMFzI9TPKK8NyQVRhuZTQ_1797332544
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 32B2F1954B12;
	Tue, 15 Dec 2026 11:02:24 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9674B1956086;
	Tue, 15 Dec 2026 11:02:20 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: sstamou@redhat.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	hangbin.liu@linux.dev,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	willemb@google.com,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v3] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Tue, 15 Dec 2026 12:01:50 +0100
Message-ID: <20261215110149.39630-2-sstamou@redhat.com>
In-Reply-To: <20261214140518.72466-1-sstamou@redhat.com>
References: <20261214140518.72466-1-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by adding a trap on EXIT that deletes "${NS}", without
overwriting the test's exit status.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v3: Set the trap after "ip netns add" succeeds, so a failed
namespace creation doesn't try to delete a namespace that was
never created.
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..8d275b6d78a6 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -1,9 +1,15 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+cleanup() {
+   ip netns delete "${NS}"
+}
+
 NS="ns-peer-$(mktemp -u XXXXXX)"
 
 ip netns add "${NS}"
+trap cleanup EXIT
+
 ip -netns "${NS}" link set lo up
 ip -netns "${NS}" route add default via 127.0.0.2 dev lo
 
-- 
2.56.1

