Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=AGzgXYCWbbXbpxxGns06w3mL3167PtEXiIDbNjLSFyMQly7m/QsO8ZMn5g0m8ggMCzP8
	 YqOE5+bJwBJ7e/R7rif/9fhJbRtVStUPysHrwuIaHOn6aD+wxxp8joSSiFM0LfSsvbozX
	 PxOpENY48RBlrmd3E+rkt6D3abic7eyf+iM1/LXejjppxxAAxOzcpeCJ9BTXzdVQ3rOTY
	 eUZ7EjAGLs2rkT8gpEbnh/ck2VY4NhRKN+bblACVyaH36nF4JjnZMEqMOtglwf3jBcJfs
	 dco1glUPbCutP7bRBalxxaqCjYhWxm1MDAOMG5uGyHCQtQMz/bCVW6d3RWb4BWBEqNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=IAvVCUF1mwYDl406QWqzYchNeGxJuXhpREFUZ3wqm3+0mfOUq5nwQ5uHitQKXUorVSVY
	 HAnmRFhO6kav2XrvLFaxIXx2zeul4vG69rmYFCJa2vpJ/MypYzAMCVvk/xE56dGW/hIRG
	 2lka4GlNM/ekKef72OTbpX2Z7k6Fg1vkHRCg8v5EcKg0Qs34hKyQ1tOi52gk2JgRuYqzC
	 bvS2LdDLhBbfDfqoJVFQBsq6BbetDQ/EP4foYUoh1wREgJuPatKjMi5tjvqpVkQaVzX6m
	 4GZzoyL4Y3XTC62jY767Ykh9qjrQhEIx7QTxSEfz7BFmQyDr5tk08D5cLARAeAMZYnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5666F606A695
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5666F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5198302d38so178111966b.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=UYSLuhBaiNdoyJFoe6zJ1gv5gTnuPu4AuKwm8HcLpBuA8VFDXhjOj50ZQUzRSV9EdU
         IMAzNq3IcMZ8v2bAfRWA5R1Y6DjeBoNVN1QrNUct4oDiGtXMgvKMKWdJc1U4EqQ1b1Om
         iTc/QuPshgdsxMAe2gBZEOSuIJ4EUN4QwdJW5S9gBZY9KuSQBst0GijCbJsk4ZG21W5L
         1OSWKtQhtmSXeb8rjb4QrPqmuPeRAvCGcVms/vo8WYwC48dsWt9W7xZFMSRLQvG1E8VK
         q/B70TCfPqABbI5c6IpXi+6MTKZJwfm5N16LRIYWX6NGr0z1gONwt3/dRB1G/a6W2V3E
         Vn1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=xGg6bOqFQpw2MsnJ7XAssB0+bGzt1/iiaCRq60/EGsM=;
        b=Vadt9VssxyKy3FrcaA4ucDqsnA1XcHfB0jyUkEPlAZpY/UaEJeV8KF+2Xnk/thvsh7
         a2GtjO2C3bZgTIKyFGg4dmHvV7fPn7OPhQWb+dWRV2sNmsaRcdgkUV/SsBAG764IT5fs
         NFybZ824e1bMu7zI1I4HR6NAJp/H/pGlI39peqzCdsKUDGDym9afuZgmkQ5wyTiGeSJq
         DJQO8STGZRXquyHxVaLV2Ko+zl+NtJ8PmPsadDnPXUMT0SIy7Xyjl0hkqGahw550rCsX
         rrTPbdVgCwIzgu+u7ap6FztQJeyP2gQpeUUgSNs7rWIuve52ZrIn+z8R80/KFz2IWHGe
         es8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=p2l+8KpT4vhBmaOBMc7YloHlmCNgpt6Ct58OoLFcE+BmCWyU50XVegq26OLLCtJj/+
         qeDJC3yN5MmBgYT0m7fTGbcaTbJJfXSal6Xu97kPnAsBCx2nmaGsF7/W3gyvyx634Ihj
         h7xdhfkYEV6wYHZaIBq1OrL1st127apbYGsYyJQlNMmZxc56jWF8Vh4kcbKt7Dm7D/Bb
         8ackgY0uE7qMOnaENtpaoeK+kPlcE4kn2KsHO1s8aVkv2pQaQpy8zI0pBIhXmvKRmzBf
         120GSqJ5eY0GMnkDfzApQh7g1TIEa0dwYu5+QitQ0PuE7njEFB8gNAT3TNE4/pQu5oCc
         JQYw==
X-Forwarded-Encrypted: i=1; AL+hErFWXjykrE3dEJr4Etr7p4dI+/u8jc+T4WhLQtU84O62dXtCkFqM0cG1ZkI58HWf2JzawmsHKdazPVRhLUs0jpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGldwnMS4os420W5PtrTNpAOmY9AbgQoba98MIVp/DH4oMx4ssl
	Xb/GXqkaiTRwWBwTB05Dugm62LZ7mlLtomeMoKOcDVktm5YDtVvedBIS0ByfymB/jz2zfncyd3I
	mANjV85K0kFJ0gKE8j8HiVHNvYsm3x/cdnd7TW2jt
X-Gm-Gg: AZFdTZev9J8B/rgJuppsIshtPQBLjLHEbESq8RM33/RqoQwlKSO/Z4y8WXKaCchxXuO
	Oy8gw1/7WUCpg1Sn0Jcm+faOSMtWTefB5N1E+s7S5Oi0iB0zRrb/ikzTiicsCWQyZHA1ffKywCX
	G90yRc9Mkh2Ebd7xcrIZz5/U1rJjDrF741ac+Xz9xWQB2v/59wYnhG9ZsEuOoLGZMXgA2eLAFJo
	MJRAeJYqtTxriMU4OTPD6yP7+Gk8YtrBGjmQQH02ZR0kpuDqhTXoWpMbm1pNmnJ2J39rEA/End/
	encTopOBrm4bpr14Zgies/C3GMU+c0eMmWiFp+I4A7tmf3k327rz7QfQomz1+YYRXHJBtHhWWnu
	g1yx806LNCCjjMkW6RhzHysEJKzl1lZpmpp4JCoYod3nJCQUqSqQR8NUYNVz2NqZVpW/TsAzvRS
	NIMVafkJhcEbkR
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
