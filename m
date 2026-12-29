Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509455;
	b=u1HNhnqbdsH+lU1fq86ketlxMC0NWGY7h8VjDOHtktsN90O6JOXqOwCWUDjYU6zs+yHv
	 Fk3LVgnb1BVoS+VPH9CuDqszhVkXzsSTX6RQ+sdJghc4KH3MRi0Y2rHedrYzQNaBEM5Zn
	 d8MQzfch43moY6HP1tB0Gm0p2cYrNZNG6OdOD25jrmrj3BPxLE5pjBer6ZgdNEHC3JXmn
	 qdkZYEU++V/eUusyPPUjvw1rGr/DK7Z5UpiaZ2u3O2bxr9YfVaBLffX1kpx15hwQcSuOs
	 Rgocx5Mh+OHW/hHmHkl2XaHLXP7ZQ1gc9idSuJ6yWOqCGI3KRs7I6KRwzx6nQsS1DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509455;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=eSMc6qdnte979CCMQj3udryuIM9GERZax1VIHJse6kM=;
	b=bxZjZ2BAYBHtvt7LJuxpt7YgJ4LE/veJzjfQ2CmWJcBDxvO5oX5S4C2jGb+Gym4ft/sZ
	 sCUPhb7Dqqe2d4ADdqlS/p+GNjQbhioiiVzbTf43FxX6kYyGdVunu1ocHzZIsiqVPnXlk
	 icnu80MdJay6FEX/AWqfNBXe8JRlnk2MNTBSeLXVzG1XlrxH4F+0HXHPtyf2N/qYtyHJq
	 CP3TrZ5kqjxLirLj+Bb+p3cFvdTgEX+EOp4dDvMVrcmKZwAGgKwUjMa/WGbnFaxbWxzoK
	 JekqZbvLHA1Ofyl6uofBuC5S4PyUcJX+Tm9DoHw7e1IGq4wCujvtm4ucbo861ClVJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b="cLRj/XvM";
	arc=none smtp.remote-ip=136.175.108.45
Received: from mail-108-mta45.mxroute.com (mail-108-mta45.mxroute.com [136.175.108.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C788606A698
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 01:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C788606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=cLRj/XvM
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta45.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bf84571f000b42b.01d
 for <linux-kselftest@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 01:57:31 +0000
X-Zone-Loop: 28096ce8b8ce6e1e9feb2d24d3e2caebef7cc9c2aed7
Received: by filter007.mxroute.com (Postfix) id 4jyxD36vwhzWZYy;
	Tue, 29 Dec 2026 01:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=eSMc6qdnte979CCMQj3udryuIM9GERZax1VIHJse6kM=; b=cLRj/X
	vMR/cw4EZGeidaQW8KpNB+qOG0wLMFiqFTf3B6tSN99O7mgipDyBCNYqahkj2rcWkJv/rLxuY2Ycc
	ua8pYzDQbz2mfxNi1WV7ylNdSrQuRtCv9otfJUvPZ+wP2TO0wCvSCKTS5mk/BLD55x7hAMIVm1WUM
	7ArOUy6h057WDECqqG+pfFUl1piS0YthpaFst93+4HvPhIQNmVAbI/J43xzTD3XWJltoaGIKRPvAT
	aQ5gVc5m8J9f3aLl5EXcSZyAflrDvu0tYHaUE0OcXG0buEZwj+tASkVPZQMBDq7Q3EyCzcy44dwOT
	p8/2gTI/ue0b6KHJSA8jT2TFdv2g==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiMSo-0000000BuQZ-0OG8;
	Tue, 29 Dec 2026 02:57:22 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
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
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Tue, 29 Dec 2026 02:57:07 +0100
Message-ID: <20261229015708.367427-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228172340.5f6d3440@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228172340.5f6d3440@kernel.org>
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

On Mon, 28 Dec 2026 17:23:40 -0800 Jakub Kicinski wrote:
> As a rule of thumb please do not submit more patches at once (+1)
> than you have gotten accepted upstream.

Got it, sorry.

I'll hold off on posting anything new until this series and the SCTP one are done.

Valentin
