Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571181;
	b=bqVv21poph8/k3perYhp5E98T6mchFAYnahjxUC9w94DP2Xdrcv58Uw3oKlObKQpUf6S
	 WH1ZmxlD1cjMfHDaHxE53RahrVBLAN1H1aSpo7NApRivbCNvwUCLJtOUyPM44VfaKnVVE
	 8LL0dyp0tLXl+TvcyvulL48+0RO3O8C+JZ6R3tpQwYosyasiCkwfMrtNRNWUhFbga65RK
	 GEVFLCCm/AZB1nZBYPzOf5ssocGvDR/VE/og4WPQ+BrR+90stZ20ukqYpWBijGKR2vheY
	 PjEMoYGP+x0OFx0rvsTQ67G7/lgZA4wkTQKl8AXcozB7VSz+hpkHxep+Kr/x8d94k+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571181;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Ln0Q9btdCaLk0YrTtsgu7MlLCmD1ZsfJWlm9kHk1+V0=;
	b=tMW7qtckhV5SRK1e74IiUNhsL8hdpYpleIwRy5c8r7E+eh3sL3gCJJnDZJ4lolzImSSr
	 kBoRw1cgZ/BTiliPkrBRSFT/0GbWmmm/ecl4CODcM8Qj5Vn7gpbOUsKx8U55d5auvttoD
	 4fOstR+UAyggKCT6fHawmEvvtzo8nAe/AJhTdh5Cd5eATkNevpMJ3D9vgy9RZIp/TWRHv
	 /WH2Il2jL0/6oJnR9ppBArcx9zlENqJIGjFdB/CP9Ji1xHb96jwuDWAG8pAg2ybKTPIc2
	 H/ioB19eVCj9bfOAOwZ4kKu9KqQRyBciT4xph7Lh+lzLCC2Hu9FTci9XVUHoMCMo/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Q+70no1P;
	arc=none smtp.remote-ip=136.175.108.212
Received: from mail-108-mta212.mxroute.com (mail-108-mta212.mxroute.com [136.175.108.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C72C606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 19:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C72C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Q+70no1P
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta212.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c33229fa000b42b.01e
 for <linux-kselftest@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 19:06:14 +0000
X-Zone-Loop: 5f1c11a9c244880b886a951ab247049b88c74ec84754
Received: by filter007.mxroute.com (Postfix) id 4jzN374q8bzWZgj;
	Tue, 29 Dec 2026 19:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Ln0Q9btdCaLk0YrTtsgu7MlLCmD1ZsfJWlm9kHk1+V0=; b=Q+70no
	1Pu+YwHSvUaW4v1MpJPesbB8gURNEOaQBrShzuDOwt4bzjoXvwS4j2syPVG8DrY/JwIvJeJaD4RD2
	P6ilREPlxAyojR5TEEchXrCMuRZ5rMcRJ+u8CsnpPaA/8BEsSjzxXl2XwqODMv01vBhbCXQaPF6pJ
	k/jMVk1C5WVxy+cgupnW3GD7tpMwG/xt2SPt37gOfWAkcGxPbC2zI9kOK1pImVat4tMfH72+netJa
	R2YDW7gg9yv0uPz7AYIrpXL0B2luSMTx/mbiH3jmvN/IFHcZhKFG1R5jJEPhZiIcs3K6pyhFtjxrg
	3mjEYOUidmJxVIsUFVcDdyYsKofw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xicWP-000000083Jc-13Ka;
	Tue, 29 Dec 2026 20:06:09 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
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
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Tue, 29 Dec 2026 20:05:48 +0100
Message-ID: <20261229190551.1142264-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-2-valentin@devling.xyz> <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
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

On Tue, 29 Dec 2026 09:03:16 -0800, Mohsin Bashir wrote:
> Thinking out loud, should we handle the checksum complete case in
> similar manner?

Hi Mohsin,

Thanks for looking at this!

Yes, good catch. It can't depend on the length though: CHECKSUM_COMPLETE
covers the whole packet, so any change can break it. mlx5 and ice already
stop using it when a program is attached.

I'll test this and add it to patch 1 in v2:

	if (skb->ip_summed == CHECKSUM_COMPLETE)
		skb->ip_summed = CHECKSUM_NONE;

Valentin
