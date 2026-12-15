Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350377;
	b=BZLI1sSwhryO8JhgJhPc3EemOe7ginZzTe9Ay6efzqlPUPo21BZB0xPhlmU1okW2r38N
	 Z8JAqCP8lSr1CibdueAQLhpCsTu9efuJlPbxDs9JqgiDC1wJNHImHQwMczo5c13GraISx
	 uLIDTTdE+nAn8utMNRrrPxVXVwVOmHYOHbn27o+3QRNkETgPFFMc4aTpmuMRQDmsc3tEL
	 BaRNNXT4sTq9+9wczUkTUQ4rHR2zZLlSGoBNtnPOF1EKi/M3OGH0t9+B2XJZQH/bMv/tI
	 vPSUiE8ss+GLhFEy4q0fWHzM5g6DStypqUlW7d1PXIxVSCl+TMT/I6r28KiLjm0+zeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0xXJzqpZS2sRzmMiKD9r/PJtaO++MsDMqPEoJZx3KIg=;
	b=V4mXYraf8cTMgaPqdbLBhQR2zkZjeuXAW+1y9TkwhjKUWG34ueTEdMYFVdpADl3v42r8
	 82Ak4n1MhBFQJIulddYuBqVeFhIxybLxCyDr08iQMEb3WWlSiBJhMcNaEEZxhqIy1fyvj
	 bGt8qo+ChsRD+BIQPWbn3dUZwAWZRu7ia/JauxG35cu70cjxiXLVV2Ry7uoIH36Xf35rr
	 Gewj3psE6DQGM9QdKWhixcTgUTQ4IH2WB2x7vNETHtujAYmCEdwKzDPLjaFq6myoC8Lk+
	 z8+ZLlYiUzIdC//gsPUcDJgvt6a1z36cZfm7a8gVXtf78Twb3CrdwWxQ31WC+G5N9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=tx7D2Exv;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C15606A31D;
	Tue, 15 Dec 2026 15:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=tx7D2Exv
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwB-003JG2-9G; Tue, 15 Dec 2026 16:59:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From; bh=0xXJzqpZS2sRzmMiKD9r/PJtaO++MsDMqPEoJZx3KIg=
	; b=tx7D2Exvrfhn5YgHhQXey6LPe+OlhL8RngpWqfOereDbwwxoOZdKymhBN2d1nxwimzsodIjQ1
	JamIPij1UKuZHWxDhT+8q2ZZOB/nl4xeCfp1HAgZHYyarW70Vhk2J89H7p7EKruXFdmqbUPahkbaQ
	fQHrUD6uK/5wya95dkUUTYrunR4sWFc21J3Y1mSD0DMtBhtXhtNpjMRdeolNkP/GJ06RTEkOPtVRO
	v1VmWO0Wqohdy4YCZBFXgyxIorw+mLo5QM12E+0CTMrtu9zfGsoeRrIO5bwoYBLJyGPayRLYsSBsC
	d3Ua17yhLzZp/5dzFuBEwLE6dUvbQQBhfZWQKA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0007px-O4; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvh-0050Zv-V6;
	Tue, 15 Dec 2026 16:59:06 +0100
From: Michal Luczaj <mhal@rbox.co>
Subject: [PATCH net 0/4] vsock: fix loopback ns local-mode SEQPACKET
 permission
Date: Tue, 15 Dec 2026 16:58:47 +0100
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2wrCMBBEf6XMs4EmQi/+iviQxK1ulSRmaxFK/
 72pfZo5A3MWCGUmwaVakGlm4RgK6FMF/7ThQYrvhWFq02ijtZol+pcKot4xJmdLF/qkPW1Ltu/
 OXeNqj/JPmQb+/d1XBJpwO0b5upH8tFuxrhvI2+iEggAAAA==
X-Change-ID: 20261211-vsock-ns-loopback-seqpack-a7ea98386b0c
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Local-mode same-ns loopback SEQPACKET should be allowed.

Extend vsock/vmtest.sh to check SEQPACKET connectivity as well.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
Michal Luczaj (4):
      vsock: allow SEQPACKET for local-mode same-ns loopback
      selftests/vsock: parametrize __test_loopback_two_netns()
      selftests/vsock: simplify loopback tests
      selftests/vsock: extend loopback tests with SEQPACKET

 net/vmw_vsock/vsock_loopback.c          |  2 +-
 tools/testing/selftests/vsock/vmtest.sh | 62 +++++++++++++++------------------
 2 files changed, 30 insertions(+), 34 deletions(-)
---
base-commit: 4b03a84818d3faaee5bea2a76a1a07cac3922bde
change-id: 20261211-vsock-ns-loopback-seqpack-a7ea98386b0c

Best regards,
--  
Michal Luczaj <mhal@rbox.co>

