Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576672;
	b=znuhIAvyCTRl/G8upft8pfmEe/At5ekJWjyx/6YyBM48NNyRhB2Ps+EG7rW+FjagRk/K
	 NGY3qpYkSpvFK2P9E19wfynqrMJ297n3wbAd+BQKSKBdcW3OL2HJDSfpo3IZkL44YNteq
	 PlUmGq/v5L2CBNedP9YEXKkfoOZgF18cmcrxC7mxdAkpd0fqy880QrF68kKUZxwnG2sYB
	 maaG/CxCI+q+5qjUagL0sQhVHLnSTx9TYCU9Vztcrmv8bNhOjvxzVIX6TdAjSCyCiCUY8
	 dgm38AcB1g3Kk0kgXMOXWYnqNCMxQfiaKI27q8B4hHvP0islO2mdwX5RVTNU3lgF/4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
	b=ZhZgSq+1nucurC3h2YyjkPUBIWgQFwbDKSP2ChgL7Fz5eUErQh8hmfoJmypxrunMX7tB
	 R+bMoSclZsWVAYpTYlNWyd7k4l8k20HCccd+hAHLO5Nam80SF4Vn+V0iVjwsIoQlbubJn
	 Bp383pEQw63mGIRwBmDCNb9WJmNbqPR96d2yWvlid+lkb6Ap5FegpvIMVsilhuW+RR2fA
	 UmymCTgqagk+U/0NXKgum8pD89tYe5U43AtwuCKGb4yfYxvuHBoKQ2zJ5DS/qZXPpdKyr
	 a/3YmN5pNiA/Am1Lgr+PNqJ49RME1CcO/qXmCf26p9HGNdSsBKuoqDYkLbN6roVdAMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B807606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B807606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923e1902276so12124596d6.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576670; cv=none;
        d=google.com; s=arc-20260327;
        b=I6uD8AM4n45TKzTnVgFrFYkiFv+V4YtviP5mZJ40VjxyYZF2UGyMCsg60v+PTKhbIs
         oTUIRgjdO5widVYxqHxSsDsgSJXPSOMnH2g/V4yK3Xd/fsqZbJC3h9Ceo7ZJnS5/WM8W
         F+Sql9paeeDqky0i0lXKmA5X7QiSGCoy/D3tsRqgStK82tzUlFnUBFBls4qZgp2xYdKY
         m48N1XDJCHuZsMey5cNnaXI7gtjbZ28kCIVs2OXassgUa9UCoUuHAeMhKWD3xty5dNEi
         +vVPNzN2BEb+ALYrikAl26cbXqsV65oTKXeHL38vgcy+F79l1K6U+kgQGn6e1dpjhOS4
         wGpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        fh=m3zRrrA1b1ORM1PLQdCRkCyNbs6sE/+mv+bz+19AujA=;
        b=iK3F1HtxUCveW7qiwMTzGutOIvSaMmE09SavrtfObglyyIyKB89VsK966jhdNYH+Yv
         1NqBkaknU4nElm4zH5mZqeo/xllg513NuuIT9T18OSv6tG+5PWOhAvArEfCmCcv6dNMo
         7DnTGQimJVOkxSh3ec76GUxb/m5rGKBVNk5iAhNpnuZn0AU2yeq04SYvJXduIO9xQ9jp
         MxCMLGdeBWc/hcAOZno25MsAMZNbcn9BxT6KPnvn54KigeYEIdf8SO8yAqO115J569IX
         Hau2KPfxkVT8BuQUqt+53ncdZMPh4zCYjAtt2gh5C1uYgpO4nSsmzR+71CMvDlZCQsO6
         f1eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797576670; x=1798181470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=BPMhysl6gyxLyIlMbT/hTE/HoYEGCgOoboO/4MCKIAap/uj/PmvPtqdx44l1TscVyA
         jRdyNuFhGbv2LfYzXMXC5zamgZA3zUyC8WPRnU8+0SeZpEIILsqjJqi6dLzeBo141CYI
         xj0Tjux231v14YmjkQVg1/atfEPTbB2LCBXoXfK2nTpc2tfKmZpXKcWGSzur9F/oy44U
         0p0pl5o07pPLHXdUN0pG7QcTQh2G+kIXpluIUzbbO0r4DasnfnHqTqTvjlWroywlDj/4
         n4qn2CRagUsjIYzXhMRPKtN8tpf+UM/2NCZOUoE/ZDGnJN2r6Bc5ErSkwheP9aQiK9cG
         UwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576670; x=1798181470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=WCdXLphtBO7spN4n3gTnTI3APXmx2h/T4MI/pUTkQn+d07FxH+oI7T2vniiDAgdsG6
         l0lHCrRiKBJntTym9N2r4kTjA4gkf4mDvRUVf0m9/5NQm+uNmL5JSCu0E64SGOFUtn+i
         nQ3SCdDFFJlNmfkubgCF5Kj2Fkx2RoHgqLN41oCKCdtTiBMYRZNRo7R7L9ASGprBA5bZ
         Zx+6Wdd2tOaMiOE6Pv436gxy77GIUhnWSDRn1y38mt7S81WMojg0MsGwrt2PcvTEYjup
         F/2qBS6KDEb+fzKnztXoIf9ngJQjDuAGiAksKWLJQiTjy3lErUabs22MlcevoEWHXT6F
         Q4Gw==
X-Forwarded-Encrypted: i=1; AL+hErF5zEkVhAJduieQ8P9UGwfEYgKfBP/GLK+oSxboPJ+Lu9yx4PFPMCdyrSLLdBo8hv9KrHgzYM9fag4lOB7wI2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdFi2cWrZnPsj246Z8AdKhGgkw4+08mMtCJK9XoZHppKQDjVQY
	bBlPbuYmnX5TkcS68ZotOBTi+myaJ/O6QctmMq42oCzophUKQNC3DzVDR/MeMIm6wY7uOqy2Wnn
	WW/8EDvVPq4yyrn8kJCnz1OXAEFH79e6eGRhtAbZ/Tw==
X-Gm-Gg: AZFdTZfEElC9hMm0hDey47Vej76rSg2rYj+PowS55PMGKvd7H0blnFFWj4VkfP88zBO
	bJ7R8RqIeEVk1UaTBsDtq6IZ976gCXJw2sTetO1aoGgK/SCmHd3fW89waQgwckaWG5Qpdr/W231
	XO1cs5U+uwuSiTu7k74U30G2pR4vLQF3vfN9CnxzMu6TiPlN36UCl6Uqwz2PyOSh21cl8EJdUeD
	IbEH7EeAweN4xaafGCnk6FOuvD7vfBdfnyjFFCtg1p0Z8tdI+BWh7SGXYJkwCBXqCkBAk2kkiJQ
	09foDUyDMBeoyYtsPFlPfk0pFPQdSxhyrpVxY2v+LuiOqe+XBxB5oTuokfaxwp+Q24o7BkRLlo4
	GQFXqQyLqY2xt3i4ifq3x2IHtYZYOHcMcX48p4PuX9RMgaVCLa9sMNcVjZ1nZ+/ztm4+dWojrhh
	cTSwxNeCoMQjnVzyTIiQ==
X-Received: by 2002:a05:6214:2685:b0:921:5fda:931c with SMTP id
 6a1803df08f44-924534e2eeemr87720756d6.33.1797576669889; Thu, 17 Dec 2026
 22:51:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com> <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
In-Reply-To: <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Fri, 18 Dec 2026 06:50:59 +0000
X-Gm-Features: Aa3M54rcGz9fzi3SipECEc2VKU4vt4tAHI8K__vv5TdWBJ8f6En_D3I6M1Q8eAA
Message-ID: <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>, 
	Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:39=E2=80=AFPM Jiayuan Chen <jiayuan.chen@linux.de=
v> wrote:
>
>
>
> On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
> > On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> =
wrote:
> >> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> >> them. How about disabling only strparser here, and fixing the bare FIN
> >> case with Eli's patch? The rest of the table is not strparser related,
> >> I can resend those fixes without the strparser parts.
> >
> > Can you disable most of the sockmap and keep sk_skb/sk_msg only?
>
>
> The map itself, as a container of sockets, is stable. What is not is
> the sk_skb/sk_msg progs on top of it. They run on several protocols,
> and TCP is the one I know is in use.
>
> So my idea is to disable the parser plus the corner cases below, and
> fix the rest:
>
> bug                                       this patch  how to solve
> ----------------------------------------  ----------  -------------------=
-------
> 1: copied_seq passes rcv_nxt              gone        -
> 1: recvmsg() moves copied_seq back        stays       fix (few lines)
> 3: empty sk_msg blocks recvmsg()          stays       disable empty redir=
ect
> 4: UAF of psock->cork with two senders    stays       fix (tx mutex)
> 5: old data after reconnect               stays       disable reconnect
> 6: redirect locks child before accept()   stays       disable redirect to=
 child

Can we try to make this case work without disabling the redirect? It looks
possible and is needed if we want to use the sockmap to bounce data
between local TCP sockets.

> 6: map free locks child before accept()   stays       fix (unlink without=
 lock)
> 7: apply_bytes after a partial redirect   stays       later, not a memory=
 bug
> EPIPE on a bare FIN                       stays       skip empty skb in b=
acklog
>
> Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
> accounting between read_sock and recvmsg() is gone, and so is
> strp_done() on a child.
>
> The parser patch stays a single patch for bpf. The rest of the table
> comes as one series after it.
>
> I'm fine with cutting more, but that needs more input on what is
> still in use. UDP and af_unix are the next ones to look at.
