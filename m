Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257162;
	b=Xl2qgkdjGWXTWYwSHVTyMLRGRgJWp1EqrKwBos9unTuO0FmwPVACDBpODCFWfcKyM+ea
	 LXLxw5d12Uv9xTtJBjluI+eFlJGuU9qy1S8rT4Zw09l5xF9kSli+qMJVhGGTI3BomuAS2
	 2AO48CFDdMwxwtfmyM8LjmVCPK6DcVtLvBqfnyHPBGhDz53NmwyYwyKof0QxRkyzS5ZQW
	 +2vhwUJbMp4DGZ1uZzFuJjQZsJQc95jjqJuF7/YBo42GiSVuNnAkAdR3gUbDgkcc1Y5KG
	 77f7UpD5Gt/gVxj8Jp9hBkscnE+sxX8NfGEwizs8N0vECAb1Df4lgel1AIzfaxJjbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257162;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PEIn9RuJVUDQz7wGjdlgGOlk/O8JJcv0Ov1k0A9GVlY=;
	b=igNvQkqXSIIDAdvXDD594DPHIf/qrYWbcvgANfHcfKHoGiitGNRXTS2nr1MQ6dZCKJrL
	 QrRVZ1O4MYiLkVF7Oavc2zBe4D4AGJFOUw50ha+Rh8sOhWODIyif/gUd5kALtsS9NNjuJ
	 K/Ck/z6ywhukto6KIzIe9mYU3Swu8WCsSyIogERG6uzeqLWbWRHOi9rC18RMGtBMdJZM+
	 EX24Ut2+9hMVN35wSrFQcKlTBeeEoGDP3MLSIhoX6rwHfWsMQ/ZxHAVr43tLzF+lyavqF
	 5oGu/7r3HACcC0myiHWClkmhQoHV+rtExtxPBVYYJZpAVYBQK6yI7ChsVv7HyBmMXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AfpVZRoe;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85991606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 14:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85991606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AfpVZRoe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PEIn9RuJVUDQz7wGjdlgGOlk/O8JJcv0Ov1k0A9GVlY=;
	b=AfpVZRoekF/IvxQK2y+uJdh0mrQ4keJjX4H+9TrsdQwOwANI7Lqxtbhcq4uOW9uoAACfhf
	joP58uwtkktOaNQlAo0MBSq7zVcp4KtKys2IciL67YD1dOJnoevsiNLsZi8lR8sfjsAE+i
	6XJVgB4f5QLke0fPisdcj9yXL+28y0A=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-558-USOz-ykYOdCZt0fR09wvpQ-1; Mon,
 14 Dec 2026 14:05:51 +0000
X-MC-Unique: USOz-ykYOdCZt0fR09wvpQ-1
X-Mimecast-MFC-AGG-ID: USOz-ykYOdCZt0fR09wvpQ_1797257150
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 40F411955E93;
	Mon, 14 Dec 2026 14:05:49 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2620F180047A;
	Mon, 14 Dec 2026 14:05:44 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: sstamou@redhat.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	willemb@google.com,
	hangbin.liu@linux.dev
Subject: [PATCH net-next v2] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Mon, 14 Dec 2026 15:05:18 +0100
Message-ID: <20261214140518.72466-1-sstamou@redhat.com>
In-Reply-To: <20261211170758.91995-1-sstamou@redhat.com>
References: <20261211170758.91995-1-sstamou@redhat.com>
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

Fix this by adding a trap on EXIT that deletes "${NS}", without
overwriting the test's exit status.

Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..f22c608c950b 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -1,8 +1,14 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+cleanup() {
+   ip netns delete "${NS}"
+}
+
 NS="ns-peer-$(mktemp -u XXXXXX)"
 
+trap cleanup EXIT
+
 ip netns add "${NS}"
 ip -netns "${NS}" link set lo up
 ip -netns "${NS}" route add default via 127.0.0.2 dev lo
-- 
2.56.1

