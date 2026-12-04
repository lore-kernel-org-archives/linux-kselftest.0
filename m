Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=csJ3DNo+b5WaDisGff7kM5yoSGuTswjYuDEE3xCmiXcspQmtBfTKdUSU66Ar5ukT6xS5
	 0NB8OCrRT8SWTfGVfJMf86/q7G1X1S8rdUyCMhH3gPC2+YEbjoRzlO+rJkUehHj52wAar
	 8jEHId9AdCaGM5rWH286SEvTV+MpQd8OEWUWmSPROzVMn1GHZtRMoi+tOAifE/sBXnlHY
	 ECvWEnu++vVMXla7haBdNTHkm3x7+6vpZya3EuJ2Ifew+heBKVThxDAHEYNLC2gOgprHh
	 a1OPTvLFMWzMnTNWmvmfDClLDnK0/a6cpTrCSVMQdfILpYoNn0KnVnGVv5Oa2FA/3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=v8Tdi6T4hLAaPLI2rfVkGR8JJ5Jrk+bWKQv+gfjmGGlYz1/Z6rLkiidTtJRDQX4DbKzt
	 bEczRTL1o8yGscGh0OUFNoECHxxqJwjFOFs6fhh3FHk2Y7okK8E3f925iX640b6ebr19z
	 LNkmWT44mCsVqAtBQzpjocMikkbFKlxzAweg16pcKuLaPl/4aPpjTue7IYkBbkFZ2YhXP
	 MxxO/LXqLoTTRR4g3ZV5FjldTZVBVzGW9PTXfzgLVVTvRB1zxCBaEs77un5JYHK84w3nc
	 eU++2yKvOrRLQDRoD+vrZCMsk5QK2q/M9SBDFBQd8Fxi2vxBSzzqWMvxP+EOALiEoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392C1606A333
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392C1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1867947a12.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=imLhlDxydbTNYy64/wHxyrjYCnc1+gkXJWeSx5GJl/eAge0ffIvdkkW981+YjTZqpq
         Gc9HWa0Z0sTXGZNZ+is/kxhJpcH2lkqvThdQ6iLUVgt6o9VAMcHlsT6ZwQedqlkOFUZa
         1TJvgDe6EEOx1BYfJgZKbIGCiru9Y5oJ0dpyfUpFaSMJLyppER5cykm3u6r63uZqSYZ6
         0qP366e3Csxwz1estYSHZ0ceJywfjkiTS/c6/CFVNLdlsbpBzXLSU6s7G9JnKzL5jCEk
         LpAcWVi4fVufCTsKIrcWsnGlJuhkbZg0b8li9/dMMUuwnTLkfQEHKIQpXaHPPAce6RUo
         RkaQ==
X-Forwarded-Encrypted: i=1; AL+hErHGqFjCKaPfCQOWxLw75apUV6VfgtG6gSJyFSThJsrr4OMTM/Emz5sOjc2J+MoyY5fI6DtitDVHC4lOkg+yqT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl1PnUIKbW2zJ+lFTpYLfaIwttYRCAVfLV8vKWhJ2mW7EY+u3k
	GSgHMfB5vXYs5HhbQ/nndheGUxLttljnkqlqgWoRpozr5ojA3htdgP4XhnoRYxR0ug==
X-Gm-Gg: AZFdTZdRe7oRrciZcel2R4Gwt4tONBRol8Q5lgeSrAqi912plyYKKotP6lzvSCm9wWo
	JMG6EjEX+TBWKkrqwUrdIoTapBL/wfQZPKW5/majXTizIF7Zta3vKo0V2S3cvfc5nQGMVAd1qr+
	0SyvkBFGInDMWNgQe0ql8PzfzK6BDEAw9YSXMONeQ1Mkc2AxPP8Q3rMaQy0dtuUpVnI5V250DFS
	Ucm52d71fg4MHchcxftAUT5MQCspz2vjE2Ranw8yha6W1cXvyzo031/I3kdK+/W4xuXUuWQ/fSV
	K9qVwJneHWDTtgVknyOhbq488PhKUne4ROJqgUxKevZOKRUv7TN7rT46Bz7o27uVdanzMqoOs3q
	eHBwpEnj9MUTddqeo3LqlmuKcoHqiFtgkCNOPJro3ArDOaS22chQvh+twE7IIRS5/GgljOzjboL
	3vB/HyCZzbauZy+FkQGwcQyvkYsucuuNdsN8yu0HOskN8R//9GAjuHeKF0ioIAzpOCXNfGVmFie
	N9oxknvKNUThfKnMgPyilCrjl65zTLxiOKE7j7UjuEJkxQr6wMDyfE1wwQG6jmZe5zmJyZdCrcq
	ZC+bXJN3c9Ow3yXW39PTbQFPuV4d17wS96bGgi4pl7Vk2BtjGb6gr4/iuMLLO/8mSYyKc3YhN/C
	wm+LlRFFzOh6+duJEnA9RLLhnV/vcz2883uvO1tFyMRnlXU4YMtCirqh7D0jHpmM+pajLebdux7
	2S1yR7nXaRAo5k9RJXyGj3ZeOrrJrUQlJGjiklaXLgM6kpSj5O9MPmBJkyM6Qr1GRs1qLrIl0n/
	XSb6BnW1hFtDBSvBeguPiswMHFduPjhnn1OVR0T801ASb4Fw/ByK1GR+5poA8i2x6RNynyYfsI5
	MdqK93kGDvJXKjDIIXEksuULHjkQn7HoaHmkdbF/ROA=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
