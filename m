Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770576;
	b=PjnOziVrSbDbXu2/Daa6Yv/11hWg/xlmEW2cXGGRbYg0Vee/wNZpd5FdPeTJVCxZHTbp
	 XMxI4Nf3/kKFmvQ++T0PrPVQ152vFTScYXj8yhKM5wAQRd2lZGrFYEoKzXAPwI98Hr+tx
	 G3wQdmHbUEhcPJsYWjL/q0HD3eE9n1COmZ0lu39IGlSBruXKWAfae59ZLN7N4zIv7lR7H
	 8tsvPooGGntrUmsh5ipYqkEx9yoslrO/TdqU9yOPKCbkkiyEuBB2UTNdzAM0QmZneOJ06
	 SgjGjL0Q8hIFcxYmECX0oq03W6RlL3UY8vooh3CdVDpl0w+yNhyHeUsakUuFbtt7M3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770576;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=9+y3a+JCS61CxmuYLuw4nARHliMFm3ktstL4FATo7vk=;
	b=qUfmxzYWBvT93POeTlQWmN7OW0fNjRzEm8Fq2juUbzXe/m7UvSTGxF9bH+vBZsZyfboM
	 QJwLkonRnNFoxq96JZJanKcuV0AWFn4FSpK/zfaw4YC2ikVxIm4KwZD1rhhuwX5UM3Yml
	 QDygAdZrQIaSsUCqjCbEVNkYE504nb8wbmE8N3dleRi4bMq1cP7Ms1dMIOn0kwpm1UFFH
	 +f3jivFQyGNIIPmOWox+Hb8Lx6SiKeO/h6xDvhGK3m70ulUBKyjNh/QPGIZJGul3RPdEO
	 yx3EnrpQ5xruPufJKnUutKRW94HssfccFS8aAPnQbaiZXZiKVXR0Z7WLC+kJMjmmDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=QgqrnsXu;
	arc=none smtp.remote-ip=136.175.108.60
Received: from mail-108-mta60.mxroute.com (mail-108-mta60.mxroute.com [136.175.108.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C7C606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 02:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=QgqrnsXu
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta60.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cf14b0ba000b42b.01f
 for <linux-kselftest@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:29:29 +0000
X-Zone-Loop: 0c9aaf710ab7648abce3d7e08443fda6c7b137bb7a69
Received: by filter007.mxroute.com (Postfix) id 4k0nnh3tW0zWZfv;
	Fri, 01 Jan 2027 02:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=9+y3a+JCS61CxmuYLuw4nARHliMFm3ktstL4FATo7vk=; b=Qgqrns
	XuAvPOFHZ6zOVgS/9akuJXgpNyRSD/x3wh1Evj+QOApLcxZGT6RgStFe7jiXTOPmWji5HyKJhD/ty
	se4ZcPcQDuBJHw/zIWPk21fi1ynZuOokZ2PoD1qTJU/UzgvK9hGUR8TKWyE/qCADlLY6gaP8Yg+PS
	x7E4LsEOzaTH0B9jTtHMaR8iQHmB23FpdPkMubobswVTkHD2bCtKOIxLuG6tn+On+CUk7tafB4bkL
	k6M+oMrq1F/InKQ+uVV2/hJL8mGuKuL7UMoLRfywTE3+UYNANTkBGJAyAsgzzU1EYbrQrEq5oNVuQ
	HsCFcIl6j9DqX9TPP6bsRsHVXNCQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjSOU-00000000CAj-2aHj;
	Fri, 01 Jan 2027 03:29:26 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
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
	Mohsin Bashir <mohsin.bashr@gmail.com>
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Fri,  1 Jan 2027 03:29:09 +0100
Message-ID: <20270101022911.2689378-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871382393.2435140.10024962244156764464@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-4-valentin@devling.xyz> <179871382393.2435140.10024962244156764464@kernel.org>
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

On Thu, 31 Dec 2026 10:43:43 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can CHECKSUM_PARTIAL skbs still reach the program around the time of attach?

Hi all,

Yes, good catch! As Mohsin noted [1], v1 followed veth's GSO
handling. I missed the skbs already in flight.

In v2 I leave TX checksumming on. Veth segments queued GSO skbs
and completes checksums before XDP, using NAPI even with TSO on.
I tested queued skbs and attaching XDP during traffic, but didn't
see fq requeue anything.

> Can this overwrite the EtherType of packets that a tc program decapsulates at
> this device's egress?

Yes, on all ten packets when I removed IPv4 and UDP. Doing the
checksum in veth fixed that. With just UDP removed I still got
0/10 until I fixed bpf_skb_adjust_room() to clear CHECKSUM_PARTIAL
when it removes the checksum start. Then I got all ten.

I'll clear CHECKSUM_COMPLETE [2] and CHECKSUM_UNNECESSARY from GRO
on every skb XDP_PASS. I no longer need the UDP or generic XDP
backports. veth.sh checks both TX checksum flags on attach and
detach.

I'll wait for my SCTP series to settle before posting v2.

[1] https://lore.kernel.org/netdev/c7eee567-abf7-435a-96bc-f640751283d6@gmail.com/
[2] https://lore.kernel.org/netdev/20261229190551.1142264-1-valentin@devling.xyz/

Valentin

pw-bot: cr
