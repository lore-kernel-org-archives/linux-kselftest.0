Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455476;
	b=rkYyC7EuF/Du7WyOuzs4DzXaKsc8XegnZV7fE8OMu/nPSDcVEJzq61AHSThXcAelVGKn
	 X0UOd85IG8AExE31tlItu6HjJh63ftJVrkVkH0ujVsL6HLiyAgNBxfsYCjZtfUjWp6Yja
	 vs3Y4+9JEvJcX1G8o4N0110aE4Ju2Yv6fs2gyK7pVeuu4rlodacyu3CWUjNE2RDRwEohc
	 Q/+9ejVgFZIXsJxIGdwYPZKQFrjV1KtfSV9h/iGYEQ1+gUX6K5gvm61zaRbDNsH6dgsYH
	 ViVQv9P2MIHWYOwCh22HFnn8kUfkPk/lyNpm7A0YqXIqqoVaXy1hGwMwRoFqLLVpkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
	b=43dtmsMoXVADwt/Ztr74oWotUn8GkYgup2oK11Ksg89uDgO9MDifoFo+VCVrjjQTHNIa
	 YTS5hVEqnC+k79DK+BMU0N9JB653E7CVJwOrgc5ix0k4AqXQ+3dWkNEAqeru8fiqyqJf7
	 znrwsvhBbuydMZWc7dWkdHFbNNgCieZkzI0ruEsS4RdHt8ozYQJ9azolmJXvpb1i4sVp6
	 9swk9auEk5A/10vjXurxYWW+0wdH+seDJuYD3BU1pmbw7ON+B4WYFnjbEwwmSIWH8ckfn
	 836MA4LXvgi8ZxadfPlbkpHnI3qiPqqQcAzEfv0iQncW9l4JdgYAXLqYP0eQy5Y7T/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBJ8qkm7;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E889606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 07:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E889606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBJ8qkm7
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso730715a12.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455476; x=1797060276; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
        b=wBJ8qkm7CEuGiLsgE7iBPNnor5/mFiJXllEU6bTPb1Ii4nBU1yhaHw0IAz2gwd0anM
         /tvaw2eWLgC1bzI2RX7z6iInwzNTTTR8/D0aKzLHRUeLTmnYhjj/NHKoBOdpe8Lu9e8H
         7Q4oa8As802HmwTPN+3M+O3y+qCVAlzgJ2/QMN8UsTTUiihq9h3LpCLnNz7z86lkKyKo
         a4l2aj0rjFpTAZ0oVFCDVqFOunqsbQRmWr2iwiMF0jGnaXSiUD2MgkdLIRq9SVO71Y4u
         etr7UxdzfajeRzhMXTkpvbnUWhQPa1X3vGXfLp/zj40WadJIw3Qt2Ix4HcZAsYqrC12i
         o9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455476; x=1797060276;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
        b=nXPT7Xz+mr/4SNG3/hBreudWBe3c4nF/tb2FibBdy6M2h8keqb3FfqydkJQXOa+t7c
         eUit5KhdShclafOx0lpgh3bHVI5XrOhtnDdmWhfZc73biupbSL9pVMnSOvjr+fkIrfSy
         NY7y+3HRYdexiArQldtczlzYGeu9o3v4h4RruaPKtv4vpg/n7nGW1KVo6BUrWD84ik5G
         38VQM1L6w2K3vq9i9KQsEKzIp9r1cGArC6dwzI+wtdOSp0MmuMcsHS40TAmisDNHwySB
         9RtY3dlnrQ2veecpnAuc4NW3tBOXb8zGd7dnlVcPCVs64+yhEm6wtUL9e1jmPFyrjSAI
         UJYA==
X-Forwarded-Encrypted: i=1; AL+hErG/1I2DgmmzgnYjYygk9E3iJ5zBK+qd7IqtXHxkBA4+lLqy2kUtq0k+w+tc3D1EHOs5k4rCJSJH3WXL4vyEpyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PwiUQpNBLciwkvWbDXpLMzIAPdZulHDa9N7/LUjeWeEW44G6+
	omGZk9xdMgx9GBA0LAl+tgVOwWOdl5wQMu+q/pndLONl0defZmArRPGe
X-Gm-Gg: AZFdTZdMB1OPzXCjDrkDQPu4qBbkaexBUE4ABuoJEYZXHyMPdIoaYnwSFC/he59jrZ9
	Xr51u5ym5I7m377HOwH+JT2NvHdp/7kdFBkW55qP6DSROfXxPALlZyQPNuyzqq6j+vasX8gChUK
	YWiH5RB80bzBxrIe6zJTjDJHp3vZ5NsIh7+76Bbwhc5ZgaE1aXGPaA7bT1OQhNjmajCD/QAgEDJ
	9xRREZLi3LoHtdLTnzWGmAeMK2R5DsyRP0H9S/LQ4Rve3uv2O1Jx5JsiyqKAzu/8qObJDBeythP
	8lP5F46y5LS8pz52Sw79IOpwz5l2U35H+lbx6TFc/TdpV658ah28oSjg6F/FUHFHgrN2OnevoGP
	hj+W/BWB14XNxik3yH2w0UZzU5bio0Pk7fJ36lsCDFP1yHBaqi+saM16D7ahqmIyOcR3RcRkGIs
	0dmaKAlfhguy6Hez16wxesAn5BjrPbK/jjGjlSJUDj1DgejDUaYnaB1JDr4TgkSof4FkZoXdnNU
	mWuKr3aCBZqeQaBSp2pX0QPUWHmiHZ4gLFKjEcEqOgFcZgjpDQN6l5THvDWxBKgOG/adTHAHppo
	ZlOJmMgI7TIxPYEUKDikWTo/OcmhKCZ87YTSf0xVCllVk8GRquVIhC1N9KFl7Z8EucHghU3Raoc
	Q6koJT4B557MdSzYQuwxcgzpaSxuX2Tz6yzY=
X-Received: by 2002:a05:6a21:1f8d:b0:3f4:79fa:414 with SMTP id adf61e73a8af0-4156163d678mr4877487637.13.1796455475336;
        Fri, 04 Dec 2026 23:24:35 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm2689919a12.4.2026.12.04.23.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:24:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:24:33 +0000
Message-Id: <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Fernando
 Fernandez Mancera" <fmancera@suse.de>, "Junseo Lim" <zirajs7@gmail.com>,
 "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>, "Leon Hwang"
 <leon.hwang@linux.dev>, "Yuqiang Sun" <izaiahsun@gmail.com>, "Peter
 Oskolkov" <posk@google.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261122041401.189733-1-jiayuan.chen@linux.dev>

On Sun Nov 22, 2026 at 4:13 AM UTC, Jiayuan Chen wrote:
> After an lwt prog pushed an IPv6 header, bpf_lwt_xmit_reroute() hands
> skb->sk to ip6_dst_lookup_flow(). When the flow has no source address,
> the lookup reads inet6_sk(sk)->srcprefs, and inet6_sk() is NULL for
> example when:
>
>  - skb->sk is a request_sock, e.g. for a SYN-ACK.
>  - skb->sk is an IPv4 socket, the IPv6 header was pushed on an IPv4
>    packet.
>
> KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
> RIP: 0010:ip6_route_output_flags+0x279/0x4c0
> Call Trace:
>  <TASK>
>  ip6_dst_lookup_tail.constprop.0+0x26e/0x1050
>  ip6_dst_lookup_flow+0x101/0x1e0
>  bpf_lwt_xmit_reroute+0xc18/0x18b0
>  bpf_xmit+0x28f/0x400
>  lwtunnel_xmit+0x2a7/0x620
>  ip_finish_output2+0xa67/0x1f80
>  __ip_finish_output+0x510/0x7e0
>  ip_finish_output+0x2f/0x320
>  ip_output+0x171/0x3e0
>  ip_push_pending_frames+0x200/0x260
>  raw_sendmsg+0x114c/0x3680
>  inet_sendmsg+0xdf/0x100
>  __sys_sendto+0x3ef/0x500
>  __x64_sys_sendto+0xe0/0x1b0
>  x64_sys_call+0x1375/0x27e0
>  do_syscall_64+0xe7/0x630
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
>  </TASK>
>
> Pass the full socket, and no socket if it is not an IPv6 one while the
> flow has no source address.
>
> Fixes: 3bd0b15281af ("bpf: add handling of BPF_LWT_REROUTE to lwt_bpf.c")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>  net/core/lwt_bpf.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
> index 72c86ff2a847..33f710d92106 100644
> --- a/net/core/lwt_bpf.c
> +++ b/net/core/lwt_bpf.c
> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>  		fl6.daddr =3D iph6->daddr;
>  		fl6.saddr =3D iph6->saddr;
> =20
> -		dst =3D ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
> +		if (ipv6_addr_any(&fl6.saddr) &&
> +		    sk && sk->sk_family !=3D AF_INET6)
> +			sk =3D NULL;
> +
> +		dst =3D ip6_dst_lookup_flow(net, sk, &fl6, NULL);

Is this still needed? Resend if necessary.

pw-bot: cr
