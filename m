Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409992;
	b=5agPkg4T+UI95uqp7fgjJKSDsOdgkEPlYv4ORyAwXCKurzZ6UrQWavBPIpG2/cvseCPy
	 7VpSBq7khAK5ZajrOkjl0Vf9c3BufN+ex7TAdMg8qO1QnoXyV3iwZX7r3utR6R0X+qRJv
	 Xm6LLLTKq2OC7HuiMYLxsss7gmUNP3wHybGHvsdMw+bUuVHeqtlaHq83cI4+RZqp908Xz
	 1T9M/p/Dmam6ZzUTzu6yZ1m2+HISWdUaTorzkgWyI+vSEAqaPFbnUIcqY3be0xUraaH/w
	 7A3QeMloDXmFhS5V1O96iSGYw4301FU8KHCscTdrw9iKLsPurMJsr/Mtf0o+1ZXorHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
	b=RbGUVmGSwPFuqEuTRhFJOkOYgra5Ni1ysbv4NxEEl+H/6mQ8UG6rYYd00+jnyoPKeJNK
	 tlqG+BOpudUKMkGieuSimNi062EPNCypEu4s+Ihz+L8j53B49Z2Pz0UNVSvMjlFlZ7859
	 pPJ8nqEwHuxeFV+w6zT20ZJNHPFXq51OE9XFFGKW+LbPU3CgWG/+fdQdbrqTYQoW6fYwM
	 AEAvADeMlhyweklGT2cFyJL7CkBHBzeS7xh9FDaP5jSGNUZ3oaOABFOFzvw0G3ENe64Qj
	 EoLYF7btJyrl0rn1oXK7uiaTAgrjN3chashQkeCbOtt4kx9y9Q7KsByD7MBuCroTZ9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E67606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so913a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409990; cv=none;
        d=google.com; s=arc-20260327;
        b=OKx7oP+3oMshQuxHDwEoAVesr+FtZhuXPOJGOKHNmy9J/FhIJW5r0onPe69FJlGC+9
         S/Lcl5TGM7X5Wn2oedfHhvJ+B326nyYEIuKMPCH0aqs8/wGKJy8vf7ukfhkMCmMRXCOb
         EM1QEfRPa5fq+UxKnsEo5YFwqPBNKLtOEQY3xcPye1erc47EI1omVv/VrzIHWe1/q5F0
         nm3NiRhkyN1Tib0QNNA/Kk7DQ+v5CHz1NQMgZKilWnX59mT8nznWUvh9xAiGiVR1t9eY
         tzw/14+hAv8YGllYaVKU12bieBi/TSdHfCabf3EM6FGx2YKSUSrf6G/VXuTf80G+LymH
         kUTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        fh=S8K0DH4CNfS3zlhwbe9U/XTMe4pZB2kdJecNwspYAMA=;
        b=LP9+6ueU3k6e+hqtkmzjZhDIASYqHiiuHcOhhjEgI0RzQYk9byVijOiOhMa8Wu7CAe
         a7mruMcRYaXLsa+ZWIXX/9BlFuI2xAfjpmnQKGf1nfs4QewGofWLAztSX6BpPJ0LbMLK
         naeaRlGSIN+rPNgRNGeiVdvpOA3WMBW9UrTvbVo4BYNIp1NpCne2zMn/PYuR2sTsDJr6
         r3+g33NAPB1Jc5IYRgJklmSCZQ6xnaTTRUiLU8uvafzcpDi+j9bTSTaZEQDBkoft1ujF
         DnD465LUvV0Kz6p6lTVLsXaUbJjjhkfym/qTfi4MqtRlvrfCw1Ws0y9541azcjNhRX5Q
         gdtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409990; x=1797014790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=RhGYelUTxgdXniEPNWhATBIu/Oflf16xakRkVyoSNu+Bm2kFjWlAd//e50Ji6tMvDt
         MIsOO8nA836CC9XiwrjV8bdyae3+3Z/mIucBKYsTl/FzJqBX7MbQuD7SWYDRfS1majMp
         XvEVibDJ+7L7aFIM5sMMpTXR6/SLapccXp5LtcBFnGOwaYxTH15ynWC5ql1Y9eX5ZeKQ
         OfH/ZbGXj5yxbDvhBb2dsJUZz9CCSVeC7g7r/pU8xK5p5a3CTy41QDSQmayWNmnHaPYP
         SEz8U6siKFqvxJli0arCKaO7UonAYbDOEBYt8gyDzMPdGc4QGtR/vZrYJ3/112rEW9Co
         quWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409990; x=1797014790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=EYqyjMgl0PIxwNmWa4493Gk0W7lNNUZxVRjwV7ilMJnQMYGQOnhrdCLvg4ImkFxAnD
         GXM12fLQ9G4wbzaTdKaU7GO5gi4/FnrpaJ2SrpkqlxwfAmG2IRG+d0cNNs8C61H4MK2J
         b0Acnf1mLszJa//XX8aEJwT+u1aM1oM4FPGqLzJll2v36fEZQsLOExUYGubTafsujMwc
         FM4aRdcQBHIT4jfhHk4ao0aGrLnYPkH27zIPpN1n6ZtX4I/VcpIH80EOv75Ds8uvrirZ
         wZ0CJ7rdRRncUkPma+Rb2IGGJQE/6XLucktfNVcS6wMBgHu3FZ3gFuvp72mDYBKJxrk1
         GL9g==
X-Forwarded-Encrypted: i=1; AL+hErE/vhX1zyl5TWi5q6VkWPHUFUOsrwn3ICH3VeYZ/yAyp+sgXhi31cxysolg9AmxVxnw4MMXwrC926Q14ujjsWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZFUVw4nT0P5FG0kQy/xNl5OcyNmdr3q7qtJzka4LluFS/qBkR
	9Yg7AKfSrFSPfmgE1ryOmzmd7xAaX65tEEf8Ajxv3QrHnen/14i3UnStfpdFpHlXfoqFTTgaL7Q
	hIi7wa3vgLhnQRIL87qXyeKnG0UUJiHRhd+Vfl4LR
X-Gm-Gg: AZFdTZemv5JxykfYa/3gG+dcPkJC3WaZTDaK0h/VNhubSk3gC2kEXr2cB00DYM98sL4
	TvRIBPUe2fgh1SvJ4loasNiDnyRH2u0vqbXnX657LSo5Xubu/HrSGo9GXY6lCWUnQalBoUXYrWT
	PFvMAoUVxfXqtJfRtXb9S9P+3lQrY9TxocLC1pMm5M6WgPKn6MRMJCPUTOow0VOeK0+01ivvt3h
	7HQw4022R++S/Kxg9u3i1hfDfPpYUxEe6nVh2jzHk2/Y2xAunfjkyF7EdLpRbhd9nYEf9x7pBW/
	ZzsrSrX1hYZdstOCOSN8BPBu8p2cvk3FGeZXCWIM44a3vUHETWUUw6ofdbKanXzzGn66ljb12tu
	9Dn//rjx7GqYUnuZV4E10b/DkSv5HdmQS4dyQYHNdgPu8VlMSwoT4uFpphWEdSTJ6GNpFX0pjsh
	5s1eNvB0XLouOcVFIC5k81RJSaqCEsAbqFGSxpD15HgZR3bmCa
X-Received: by 2002:a05:6402:3719:b0:6bc:c275:3deb with SMTP id
 4fb4d7f45d1cf-6bcd86074c0mr7239a12.33.1796409989908; Fri, 04 Dec 2026
 10:46:29 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
In-Reply-To: <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:46:18 -0800
X-Gm-Features: Aa3M54rS5U2OsApBrpiPqS2bAfpLk5LEy0wLJJ9MT66xySnc-MNjIBn9s4C1owg
Message-ID: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Software TCP-MD5 and TCP-AO compute packet digests on the CPU by mapping
> skb fragments via skb_frag_foreach_page() and kmap_local_page(), which
> dereferences NULL page pointers on unreadable net_iov fragments on both
> receive and transmit. In addition, tcp_ao_verify_hash() ignored
> tcp_ao_hash_skb() errors and compared the incoming option against a
> zeroed buffer.
>
> Fail signature payload hashing with -EFAULT on unreadable skbs and
> check hash helper errors across TCP-MD5 and TCP-AO receive and reset
> paths. On transmit, disallow devmem sends in tcp_sendmsg_locked() when
> TCP-MD5 or TCP-AO is active on the socket, reject enabling TCP-MD5 or
> TCP-AO keys while unreadable skbs are queued on the write or retransmit
> queues, and keep a defensive guard in __tcp_transmit_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Fixes: bd61848900bf ("net: devmem: Implement TX path")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

This patch is too complicated for human review for me tbh. I would say
drop it and post it by itself in its own patch (or even series, yikes
this is complicated).

Or maybe a higher expert than me would be able to review this.

My LLM is pointing to many issues:

```
Wait, there is a TOCTOU race here that lets unreadable devmem skbs still
end up queued on an MD5/AO socket:

tcp_sendmsg_locked() only runs this check once before the send loop.
Inside the loop, wait_for_space calls sk_stream_wait_memory(), which
drops and re-acquires the socket lock. If no unreadable skb is queued
yet during that sleep (e.g. the send buffer held only earlier readable
data, or all prior devmem skbs were ACKed and freed while we slept), a
concurrent setsockopt(TCP_MD5SIG) (or TCP_REPAIR + TCP_AO_ADD_KEY) sees
tcp_tx_has_unreadable_skb(sk) =3D=3D false and installs the key. When
sendmsg wakes up, it loops around and queues new unreadable devmem skbs
without rechecking tcp_get_current_key().

A second path doesn't even go through tcp_md5_do_add():
tcp_v4_md5_lookup() derives l3index from addr_sk->sk_bound_dev_if, so
SO_BINDTODEVICE on an established socket can activate a pre-existing
IFINDEX-scoped MD5 key after devmem skbs are already queued.

And once an unreadable skb is queued on an MD5/AO socket, two bad things
happen:

1. On the normal xmit path, __tcp_transmit_skb() returns -EOPNOTSUPP,
which tcp_write_xmit() treats like a transient error (just `break;`).
sendmsg() already reported success for those bytes, so the unreadable
skb sits stuck at the head of sk_write_queue and stalls the connection
until timeout (or forever if ACKs keep resetting probe0).

2. Worse, on current `net` (90ae4042bd9f), if MTU probing runs
(tcp_mtu_probing=3D2, or =3D1 after blackhole), tcp_clone_payload() copies
net_iov frags from the devmem skbs (which have skb_headlen =3D=3D 0) into
the freshly allocated probe skb via skb_frag_page_copy() WITHOUT setting
to->unreadable =3D 1. (My tcp_clone_payload() unreadable fix hasn't hit
`net` yet.) That probe skb then has unreadable =3D=3D 0 with net_iov frags,
so it bypasses BOTH the __tcp_transmit_skb() guard AND the
skb_frags_readable() check in tcp_md5_hash_skb_data() /
tcp_ao_hash_skb_data(), and crashes with a NULL page dereference in
skb_frag_foreach_page() / kmap_local_page().

Rechecking tcp_get_current_key() after sk_stream_wait_memory() (or on
new devmem segment allocation) closes the sendmsg race, and checking
skb_frag_is_net_iov(f) in the hashers (or fixing tcp_clone_payload()
here / as a prereq) closes the probe bypass.
```
--=20
Thanks,
Mina
