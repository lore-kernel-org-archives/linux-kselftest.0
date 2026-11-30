Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796066436;
	b=b3G1D7FDZmHrx5Zqvz6avIIYXEdHhYbi5KvVKMZkPumtTMN/IDoiOxoAMYp7TeK34ofr
	 nB6HFbArM0A1wCJ6ai9Lb/HEr3rSvu7mVw0MRq2agWxthrfEc7qBTb+H+xGkjfrnm+WGk
	 VhUg9dFWhkJiVZ5sCr4yfKmfzsyVKN1iM8MqKi6B6NGMJ9bzKaC5FRYpGzgWsDXMohHFB
	 82ZOQ8n63Cj4YcSRHmRw5WTw6sJDz99pW12nM+H+fdMYZ2iX0DhaX57ISfcHFOfDcPiD/
	 ZXZ1dZfLG1Le+flFTRLAkCBWMWIqqzLCiMoBw7v7lfJDt6/OupWKVABNEA7WtM21zgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
	b=A033cj/fOqTcfWdfeFFeqvLafe+cUlxxx1eBVYjZIfTT1TQPS6pg692EYXCoCs6rzuwW
	 XGcWHBPSmM6M0jqwR0VU57WIOVXNuN2u8kcwo0YAkRjkHAAUGau30vkSENQp523u/N0Qd
	 j0QehILgfWCsUF4rO0svToGYsMt0nFYMe67BXOtT3YuaWpwzC/YHqK9Q0FmgDjbnfhwRQ
	 qj7+BEeN3MOPU4IBZ9ptkriFt/63P5XIW0+HpCyDJ6kAVy8E3hERsrydQfdAieQFdZENK
	 GuK5h3mDw45x5O4fGwM4e8XnZjoEVM09w/uhVzoVX+ShTMuvlFFMx3OYYKnJgJldFNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A378C606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 19:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A378C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51c294cef6so465090166b.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 11:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066434; cv=none;
        d=google.com; s=arc-20260327;
        b=dnw88efxOWvvzy5/hntmYSOft4DWk3lVFgaxn9WNvlGFOWknCV8baCRdK1Ogmo6J9W
         Hpx2ui0FQPAMxZK8DDR8OVDpf3UZZA6N1xIxNjlQRWktDYex1cbuZz05nRgqAr3Ql3YQ
         6aOmSvRnS9ZJSulUi2seRF8FI0gl4zIQkLgD6+RPi8eMpUDjW8seYn9SwFlVqbwaML0b
         QaePIHorN/GtBkmMzvTXO+gBf0G2A2nWd6DZTcVo4cW3OGPmKwLPK4REaBn9+CouLCdD
         SiQ+HNv4RUyguqm5BsFeJ9PiJ8Jw1mJ8Et8dYJlkxukAfXB03Bc1tMMsOODJ0vq1xABA
         ORCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        fh=iePqGmya9i0f2Pc7oPESXD6+mK6tcWUOivdP8HpBDb4=;
        b=TM5TL1ysiV2KLInq8NhWroKsBt+AMK8xPRfH/t+jqM0ENXFi/YvfOkITdNZ6CtX+sB
         ov2SAyAQyG1Xj5JBPiRK/u2XHGCZWHXal2JfCHnlRVnaPRpzgB9VsiaP3WrFKKcq0+Bx
         TC4yIcd4EPK8DW3c6wB2ezTyd7UqGshQFURCT6zAwW7JCptn1tq4Cf7+JLDkKO7Sdxja
         mB5YkJLfW/Mck2fQgWrbn4u1tywWJ7/2scFBrdG/8CXUOPov+nQQ5Vf8GKLu8o8jeuQe
         c+SDg6XHTRy796q9zxaLrSXECDIscdX4XnfyrWsXJcXFJWwOyAVNwK0fE5G3FpqJw2f4
         HTag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796066434; x=1796671234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=MlpB9APdnN0GpK+4NNfOGJtcsEZE55HzqteBB4tUWX0550e2maQLQ+v2gOSVjdHXTt
         t9l9adyhx5YbD4Z+LTnsBVNiA814NCQXR8wtUQ2prVpmhnIROwJQ7oMRSUiYDbspGkn9
         VeE9snu+Otx437Y5HuRlLYZ23k3GqE6swPHX8QXlJDWZde6OmdGn3JWeZxOfOhZcdDzi
         Kpuj0GODe6d9jg99Owt1Jp+2h/4jTVMzZ7LhOw+45b8lcaeQr5bYoqtU8g2Kq6As5yXH
         wosm12nqC3XMpCSWS+1HwYzSA0ijx4+9cgIY/0tvc90esNi+/w3sg3MFnWLGSMnCAjyZ
         4Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066434; x=1796671234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=jUzDoMBm79m3XueiikBLAii3rTbDYhUutXBf7TEeHUqTdBEQ99zJNzb/aZfsfeaCt+
         grYfB2YJt60aL3B7RI1BSwzupYrbeiVW2QqGXNNBJPi9ymngq+t6hwnfRoreXY+MRmeO
         cyLqpC6ZyZ57X+6fKhX5Tyn+TXo5Zr1aApHcclmfs3SVb5pAyTpR+sNa9KMmQCPYNFE3
         pCAA+Ts1kUp08NGC7aI7wSStyG8f5p7LI/I8f9uklZljWz9FrZtKBhQ0qwlkYK7YQay2
         zzq+W9ItFirGgcc9lzfuxC0SyQsC+M6Xe3mdsfTR2Stos42+JTwqKTRhDXaFTOyKHVzQ
         Tsug==
X-Forwarded-Encrypted: i=1; AL+hErFNVOfkZEHtnmt/jx6bxAQ7q5IOw9R06FPK96m94/2DboAJJj8luYpKmkLVZHTVoCkSreGqFhbAlGrujWibS+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/izsDKx9Ykdkadmcm95iSslYCtFqeM1Z00lf5GSTSorwizK7UV
	JNw6HGlPEvshukpCvrX31xi5Sfwbf9/w/aGFSUy1z2gPZMgHC0wLsxObIxoBSvnKZ5lPCeTIcFL
	jsycL57trDY5KgNv4upQ222NEnqnYLZdwPqyHJ7+k
X-Gm-Gg: AZFdTZe688RleUB8NRQySZVxbDthybvgRS+n0kHBIIEkv4d3YQzlU00n5LbU5jTuSmT
	FEntiEhIZxY4+ilvIM+CKcoBbrVt5ZXEf2wEfydljXSnP/VaVT3A9/778RfJchkGskHHDcEMiRC
	OQJzKELRI0/2Kcg+zV94JPA7pTpoTIa8ukxGqf6eUsCU2Y4dugSU672RkZRVS53WeWp1fUmKQC4
	CQZmhBnP9LssVfUirGLbE85f5dP7tlbE55TfHwn8eYLUMN+HuAk3bG81HNFoVNZLSd37ES7wfx0
	B8IMjFIugimB9LPFR8Uc7raNLyqDXuza/UYTtlleyWqbIqfGSQ4FGEgk2EmyiGNj9Jg4FQGOck7
	BzGJ2lrsy7tYyTxYh7BVOJFz/OO2q4CcmKfcHFQgZPxl4tkN7SDSVHw2+Cg0=
X-Received: by 2002:a17:906:240e:b0:c4c:eb17:3da with SMTP id
 a640c23a62f3a-c513ab09d39mr1811032566b.22.1796066433327; Mon, 30 Nov 2026
 11:20:33 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev> <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com> <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
In-Reply-To: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
From: Sid Nayyar <sidnayyar@google.com>
Date: Mon, 30 Nov 2026 19:20:21 +0000
X-Gm-Features: Aa3M54qmPh_FZVcLziBFkIXlNvDSnWkj90ms-X4HyXuPnc58ZhrwpImeSiZtfEw
Message-ID: <CA+OvW8YZ5pHx9Q0sQEskjDVO6M7ArGyVtj4NmHarJpteC69=Jg@mail.gmail.com>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light skeletons
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Mahe Tardy <mahe.tardy@gmail.com>, Anton Protopopov <aspsk2@gmail.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Giuliano Procida <gprocida@google.com>, 
	Neill Kapron <nkapron@google.com>, =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Maxime Ripard <mripard@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:21=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
> >
> > Hey Sid, I'm working with Anton and we are interested into merging this
> > to have this for 7.5 eventually. We've been following this and since
> > it's been something like 20 days, would that help if we re-send this
> > patch set with Alexei's proposal. Thanks!
>
> Pls send it asap, since I was about to do it myself as well.
>

Apologies for keeping everyone waiting, I will send out the updated
patch series in the next few hours. I was held up with other work, so
I couldn't finish testing the patch series earlier.

Regards,
Sid
