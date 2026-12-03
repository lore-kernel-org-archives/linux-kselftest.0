Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265609;
	b=e9FtXl73Z0cxXTxA6yz96UgR3JyvAz5PAHl2LNtcGQTkLObmc5iE8UwWdm5HkYiaKgMt
	 /rWwZ86RU0vykIN3UYkZXS+O/VmNhtwExYT/IbGMH5mtzKQWotvm3mpVP8o1hDjCIVCL4
	 Is38sWjy0+Sx6oOZ1EbRWF8gAmARF/Q6gNrU2bCtA05enEY8SFYA5vI49cHjNqeiI10M9
	 TaoTf9ZbwqGXhTwK5Hnm90POYBPeOpWT1JMi0suFbS/xHhF7zUY1gHfd+SzRGtBBlKe9k
	 VDM6pkcBwiseH2T1foOI6CZAxJkeqOxAbzTmOoTLpPCmuKjDwYb+JotpJxSa8YT7vXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
	b=MK6qKEJWUoT1FjQvhPFDjmFH5ErgPwWGnBUlKBLV3QXlLEO00dXnLYC8HJxDpFwMk6bf
	 700Rg01JWQ58Mn/eJfaVpJ5uxd4CsVCVtLUnwRx40CQodNpCbw1gI1rLuoJV/881pOds6
	 1+OacSmZA8TuqOlGd/aCE0lk36nRB0y3GqLQ/M23rG/M+dXSZLTTSD40hw4Dcu9m02jxP
	 f9/pEnOKoZeCouwSL3SW3k0ZnJP7EqaJw/Ols1RHCaxt42y0g2r3v0vthUPR/Hlw1WQV8
	 0zxDAIvz++4U8Fq/uKgS0G24nclj9h7rGsao5bzO+B2PH7NF0SOgvfDfpil9NvJDClQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F27606A68A
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F27606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso3389811e87.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 18:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265606; cv=none;
        d=google.com; s=arc-20260327;
        b=LrAPeCVqiZhhgSXo7BYxwfq/REfHSVqhMrSziZbox5lkIGdTVbnaUSRACzkXyhABZQ
         1TrcDLl0s4FQXHa5brXGqVnYgl754cIifqwlFv6n0iodz2agaF6PHqLmY3t/frC2yC03
         9vRWMpDLh5yEe5/J3Cru6eG2cofAZvkBPjYCFSKthERnYJvT49pGsccYqAiQahhHsyc4
         F+tdz6OM0HtkamzTALWa/oLjWtfcZkbU30dLScxrdFndKOi4VOKsbvQsNIUMTtZaRSEz
         Q75mT6ZKY4Mxj3wiCnF77qANGCPrz+A2Oc93EQBKq9mcqMN94ySdgnjOASy/fwazrY4U
         opoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        fh=5nfIsX+msc2bIN0AwFUWl0WucsVlfRBD/+q0JzqFOms=;
        b=LoAWrkT+xPcD8qt56P73SqfPkVEbx2UujSFMrL4wm6aXenn8Wdlq89hxZA8Y98xuoO
         ee+5EFWNaZ07Aj/II3MWwwDP+4sOEK6tQFEiSh1mdTevmiE6pUGXoH608a70pihtqKoW
         G9ImsGQJArpFk1XzIKNJrQzQNy8kwoMGyQImrBpiLoxABDENI3tihhZLFnQRTckwsm7u
         YSvw83DKuN4cgWheiFf92+JUu71NXvUdgB/T6WkS33hwVGtpz25zsA0lvGXICXrZdBys
         t+nSszwgfdglsbuBHyvPSzgV1Eul6dwpj2kO7tiXKILPKq1TnRELq0y+y0K4UH8K1XnV
         hC3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796265606; x=1796870406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=Rg9i2nwjfrndOG//G6QcF1TB/zW3oDX3UCVIuadxovQQiHX0imnfVrxSrqSctsICqI
         7V/t8UOwkSX38KzigpNntih+O/dX9XQOs8BIinUHXpxKgGqdDeVXjbL3U7fBP7aYkJga
         s6/krzLV8BXBY9WksOltV9iug55fZWnaPN2frj2B2yWQw/OW1Rn6DfU9U0Z6uHeHSmqw
         FG8Q4AvPylawF3WTMgAStaJYw40Gg/z50ZSGLgU+MICgxEw3zqVgDCdfxlwIbqnOF1iZ
         rhM7/ojde73n+nGGkWJuH2mpMK49S8Ss2F2HyvTBOKyH2wneu4cj4iMVZQhTQb3bLS6s
         6sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265606; x=1796870406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=TJn8H2eYLQXBruWBaYU2ZAXUW3hiyoVZKTlFzzqpRpDEz37uO/BoMUxPz4mt/kXt34
         VLQ4M+eKROQzV1EK6sMForn4mYK7BmT0+nO1vCVYm7pt/fZU+Avx3HptFcY4bdu/d4+c
         iW7OFH7kYK8b+pJTXyzy+DngIUTIZSZInAwb8DrYv6k8OqfjAefJ92GVLjy6N2EeeR3s
         fMRUmJ0Jyp9NeiqDaILUKuGdPrJNvp6vMGmjeLRR+1Sih5qIX6Lw8+GSCLbe5TR7ECig
         ZQ6jIqVVtbzFJbnUrWwhid/p0jzRuHye/6w1taXLn4G/ykkFa1nFCowZnE84p/Eb7m8b
         tEiw==
X-Forwarded-Encrypted: i=1; AL+hErGvXeeRjBf2AytURYNEyu3bdBRUeLKZS+0Z9gwXKRDJhsKYSLTRvGBpbF39rgC4AIyD7/QklIna8ERmER77KhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kYloaRxV3U7QClAO+8vFhBvRPWMXxEjlLr3iNNZKKLnqHa1/T
	C2TnXiiZFWb3h8PnRT85XGHHhzTLe/si5iROb/jVuNk3FNFeopc8uUyfGaMTt73Hknd8wZGvcbr
	Uvsm+8d3azLgcr/qvEIYPbJg/DMmvYW1Y6C1INY/M
X-Gm-Gg: AZFdTZfZnhZLC0bSiuV2haUz6o78goPim2tpEajnWj64OMyHAUyYocNuPcDBt1oCyMR
	uj04FIxeYJ9x4PaqH1IzEIroF8PXtMVzNk175t/3KQ73Qf0xa+Q/oQ0cFyNA7wPgHsyRhRqnQxz
	OPLtfavgLZdSD0lDEvNndoyN8JUtebVRr8mcjc8XKGq7aP+yejfoBcK0t7KwGn5d305Tk06KP1r
	ImSFGeD5OoHfc0CuLpwGefBdBnmp0z4YNNe3npiNcuxT7nheb4cbMKiQamnkVkn3RtxH/BnCPxd
	zths8xyd0+d/pNzDKbmip2v+WXvv+NR2emtAhJvbADaSvDzbx+Qrz7ljmAtRlHHGJLIQugamOT5
	wx0sVcWbsCkHe7Gqxp15rzNHDQLYX3+WJGh+cYQblDFv65hG+PcM0Qi340bXZ7TbcBOkoAf1yPM
	SyKKJb9zJ+ZGfIAKBrcVjj52tpyRc2n4S/NmFCiooOPKV6H3A3Hwt9VvviY2BgCMOXoLaEZ4eqI
	s/IEA2MdSyQxmDOxTggRj/9zwvjvEKZ0vU=
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id
 2adb3069b0e04-5c1bc7fbf6emr12441297e87.16.1796265605852; Wed, 02 Dec 2026
 18:40:05 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-7-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-7-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:39:28 -0500
X-Gm-Features: Aa3M54pUL0-_11ekcuK48zGg6OaMwC5q2CpQbcdMNCK3nvuwc624w4MnzMOnqHk
Message-ID: <CA+FuTSfgrjqro7OqikziNVXZBKzuTtYPV3C9fGC4DT6iJ5XK1g@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/11] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> A program at TC egress can push headers, for example to encapsulate a
> packet. A locally generated UDP, raw or AF_PACKET packet gets only
> LL_RESERVED_SPACE() of headroom, so bpf_skb_adjust_room() reallocates
> every such packet.
>
> The kernel cannot know how many bytes a program pushes. Let the program
> declare it with a BTF decl tag on its main function:
>
>         SEC("tcx/egress")
>         __attribute__((btf_decl_tag("tx_extra_headroom:64")))
>         int prog(struct __sk_buff *skb)
>
> The verifier parses the tag when the program is loaded, as it does for
> "exception_callback:", and stores the value in struct bpf_prog_aux. The
> new field fills a hole after freplace_link_cnt, so struct bpf_prog_aux
> does not grow. The verifier rejects the program if the tag does not
> parse or exceeds NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes).
> tx_extra_headroom is then recalculated with
> netdev_update_tx_extra_headroom() under RTNL whenever an egress program
> is attached, detached or replaced.
>
> The egress programs of a device run one after another, so the headers
> that they push can add up. Their tags are summed and added to the
> headroom for XDP on the veth peer. The total is capped at
> NETDEV_TX_EXTRA_HEADROOM_MAX.
>
> Tags on programs at tcx ingress, on tail call targets and on freplace
> programs are ignored, like "exception_callback:" on subprogs. An ingress
> program does not see transmitted packets. A tail call target or a
> freplace program is never attached at tcx, so its tag is never added.
> The tag on the attached program covers the whole chain.
>
> Only tcx is supported. A cls_bpf filter is attached to a tc block,
> which can be shared by several devices.
>
> Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>

This probably needs an Ack from the BPF maintainers.

Same for patch 8 which is all tools/testing/selftests/bpf
