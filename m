Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497728;
	b=RdJuZg8gr7rIsSnMIetKnEamIY7LXaUw0rn0PU6AqweJdppaUViwTHBv9gExNhSTT3aI
	 ETEFirA0GeVhggVhmDsrIgJrh2Sak4PRG1iaoONdWU0is2Vgjq1+MjGIahhD3gR47py0o
	 7opvH9piB4xzg1SIjwKGhjU1euf/zFCqGjRxNVpZrLpwZ8D5Fh9OYE/VQ+z5eyunszWYy
	 pHb2/8UqPM5rpqs8HmYy5S6k50DjGrgTu67NRjWbOYBeFmtRYZ3kUjziPkZa/F2redCnJ
	 hfsog+F78Z0wevfdcDOGl0vPQscCASu1AVh/O8E4MTRygVdm9rLuhtxlOzrvIshbByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497728;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=d/4ZYfUTwciKo/GJZUXsd/ywrUoU9yXa/TGy903Y4Us=;
	b=o1vlR6qmuE6A2R25l9hMPQw4YHMBdGY00Di222+EsjKbHbFluYYnu8iAnVLpef6jutKs
	 XrDEYISqikYKyJrYu9+vQ8zWND77+asBAhNHU18vlj5eYSGR6WLQ2cmBvEhNn+WEU7qXB
	 R9od799b8wfRrJPFvox+iHRgYvFM5u9gkZxykX7XjZUU0pRl0CoY0jL7mHkscfvA4qVUa
	 kaG015jhlhokuuPst38Pt6b8D84TVS52Dz4YoiWElLGN1E0ub1CKX2TvhQoVw2j0kcQfW
	 EuetyD53XD76ex0z9+T6Dqvgrg2g3frAXSrZbvBo8d7vSMbMU06XmPzE+c5VS+DyxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=aa2w6GcY;
	arc=none smtp.remote-ip=136.175.108.137
Received: from mail-108-mta137.mxroute.com (mail-108-mta137.mxroute.com [136.175.108.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830B3606A685
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 22:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830B3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=aa2w6GcY
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta137.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed144dd000b42b.01d
 for <linux-kselftest@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:41:55 +0000
X-Zone-Loop: 84ac680a442d205b2b4628877ad853e636fd2477bbf4
Received: by filter007.mxroute.com (Postfix) id 4jyrtS2b5dzWZpq;
	Mon, 28 Dec 2026 22:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References; bh=d/4ZYfUTwciKo/GJZUXsd/ywrUoU9yXa/TGy903Y4Us=; b=aa2w6GcYlTwYLE
	a5/G/kE4REePpdCToofRErdUQyW7uj/o2o/Qzdlg+iAMbUlNjKCRavn2ApIoBiKoLxxoFNiVfQZMo
	fvv4CQc6I1hM2HkupAltEquhA+JyEGMgTfx33gwpxt1f9552elYDOgJWQRQDrbs6H3zLud0E/5Xb7
	kDKVOSv2I/qsD7b35hRpVC3DTovm+bu2nuTkrkF9ScEB9z8URkX4NnjzyZnugY5mfEGuPuMVMBkEy
	7j+VYp70S5owuAzR9b435pplQ/+Ark3BJchESQb6377pDjQyCTul3GS9F86t2y29KXj3IHwoMiJxl
	nEmkzVA4QIEiYhsxtyQA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPY-00000005vJJ-31ig;
	Mon, 28 Dec 2026 23:41:48 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 0/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Mon, 28 Dec 2026 23:41:03 +0100
Message-ID: <20261228224107.3297441-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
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
X-Authenticated-Id: valentin@devling.xyz

An xdp_frame has no checksum state. After XDP_TX or XDP_REDIRECT, a
locally sent packet arrives with an incomplete checksum and is dropped:
TCP does not connect. Found while working on an eBPF data path for GTP-U.

Patch 3 turns off the peer's checksum offload while a program is
attached, as veth does with GSO (dc2248220a4a). virtio-net does so on
receive (e59ff2c49ae1), mlx5 with CHECKSUM_COMPLETE (5d0bb3bac4b9), and
the xdp_synproxy test by hand.

Patches 1 and 3 also fix a silent bug: after a program removed an outer
header, the stack could accept a wrong inner checksum. Tested with UDP in
UDP: net delivers such a packet, the series drops it.

TCP with XDP_PASS gets slower: in a KVM guest, sendfile() by about 40%,
send() by up to 20%. A program that changes a packet now has to update
the checksum, as on a NIC.

The test_xdp_native_tx tests of drivers/net/xdp.py fail on veth without
the series and pass with it (GRO on at the remote end). The XDP tests of
test_progs, veth.sh, udpgro.sh and the two changed scripts pass with KASAN
and lockdep.

This series was written and tested with the help of an AI coding
assistant; I reviewed it.

Valentin D'Emmanuele (4):
  veth: reset a verified checksum when XDP changes the header length
  selftests: net: udpgro: do not attach an XDP program
  veth: turn off the peer's checksum offload while XDP is attached
  selftests/bpf: connect with TCP through veth's XDP redirect

 drivers/net/veth.c                            | 12 ++++++--
 .../selftests/bpf/prog_tests/test_xdp_veth.c  | 29 ++++++++++++++++++-
 tools/testing/selftests/net/udpgro_frglist.sh | 11 ++-----
 tools/testing/selftests/net/udpgro_fwd.sh     |  4 +--
 4 files changed, 41 insertions(+), 15 deletions(-)


base-commit: 5622dfedaf514fd78a117364acdb40b4cbbfe2d0
-- 
2.53.0

