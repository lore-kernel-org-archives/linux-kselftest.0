Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590562;
	b=38bS4kGTKcMca1N1iUOZO3fV+1twUbCaOGH1gkKntcZn4hWqeDGr9SJ0kZNi9yEQZZFp
	 EFQeBSVJZmEyFiO3CMKYxeLfSypXGxKAPhfbP9VVcKlKjaEGwQpdVDlswZS+7lPJrRq8f
	 KPhEEFwgohN0DWDKOGj5JwkWN0D0IQqdKWNp1U8+QYxXfAvJ4vp30RgtGOWt6t0F+u/x2
	 FTJPHH8M0K8LSJtYuJgiG+SSP1p5q/k8Y7SUIi5f89zWUdPHHGo6fe9elK6qzlkAjImlz
	 uvLZySpIRBjTFHy4X7f4KVvadY/o/z0mNik813jHVz3yi/e7PRAja+gDJjQrbZ+erzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590562;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=18c3qhDc5J7t3mQz8gXUK/837LBGUxKaDxO6gYJCbYg=;
	b=dbOqG1GSDBNFEcQdW1ro+Diq9dLfWZd4l+LjhaqOkwiDjQMvPv8KeLf0F/T6L2TpmABh
	 3WBjeoV16Y5BLzs1nxHHgM8aHFC0OUqzOiS2vO8PTYiBd1m30XoY0LCN7hfY/CkbRiPEq
	 hdZNnsSWbbMryxgdX26N1GtR1knbyqCJsCIAcI1e+rLxnUUyQoFJ5/hXKyAly61YG2PCy
	 jG+XOUsyalpKlmb8MArutDNwuzQoQVfnL4ApY3yjZv6KjXYfudpkpEkhdIQE5PF5HGQrb
	 2ya0VkRCECB9UpKVAG0CP5TvPcbyUSP9Ttuk4rsT8D+PCNYPTkVFWOuh98roM1M93Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VojlFqhV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A585F606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A585F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VojlFqhV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797590560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=18c3qhDc5J7t3mQz8gXUK/837LBGUxKaDxO6gYJCbYg=;
	b=VojlFqhVz3ea4YDO76+siv9hr3e8R475jxMKisE6rLrdc3AH9+a99PfOq1O+bVP/YjASJ/
	zTU0wSOQoNJeb2MvAWsJ2iM2rmWUZMrcJpOKjACJ9mleB4zwJs3jOwNQiJ+3blaZWnajN9
	T4/yzsPmMjy43J3ri+9wMz5ilzIqJrM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-602-d5svH7mTOHuANnbhbxvtZA-1; Fri,
 18 Dec 2026 10:42:35 +0000
X-MC-Unique: d5svH7mTOHuANnbhbxvtZA-1
X-Mimecast-MFC-AGG-ID: d5svH7mTOHuANnbhbxvtZA_1797590553
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3FBD81800542;
	Fri, 18 Dec 2026 10:42:33 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DDB7E180034D;
	Fri, 18 Dec 2026 10:42:29 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	hangbin.liu@linux.dev,
	liuhangbin@kylinos.cn,
	sstamou@redhat.com
Subject: [PATCH net-next v5] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Fri, 18 Dec 2026 11:41:56 +0100
Message-ID: <20261218104154.38557-3-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by enabling set -e and an EXIT trap right after creating
the namespace, so the test's exit status is not overwritten.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v5: Remove unnecessary `|| exit 1` from `netns add`.
v4: Add set -e and exit if netns add fails
v3: Set the trap after "ip netns add" succeeds, so a failed
namespace creation doesn't try to delete a namespace that was
never created.
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..dd3849e550eb 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -1,9 +1,17 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+set -e
+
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

