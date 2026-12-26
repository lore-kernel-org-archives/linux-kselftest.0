Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312657;
	b=lvmJHl+SgR2WDrJny3rB/jv+A0EPghui7CBF5W6UDwVQvgTdsQwY+JAb/alumNpOMzUE
	 b74olqC6AxFBNADuLmmqL/vGB6Hz8XGHEG+Xirbqg9zLfFSycDxMMjm9uEsgXIiGXqgvZ
	 E4FbVv63o502eCfxanRPZ4liw23JlczbrR9WTI6A08WMnthFjGRqLvenxpYwvdha9wrsD
	 crVhmRMQIgyTxl2DhOGecopn1nCY93JecmxR5mSIbRylA9MKveqZQwt6BvckRHeKVyTMn
	 eI6ubIlrkWFxZnMiTREAuxwwPtoH9yKVU9blsd0enAmpGj5klXc+JJ3mBbaMz25ocXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312657;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
	b=Nv7Sm/KX2zRxrj49DytlwF0jlWoNEfl6IcYdAbLjEVZ9CEOpiD49+HB+GnK/TlJI7xOg
	 A+gNjAg+DWf6xq35BN0akiGULfqVg7b0pPFNXqsorPmyANqgpOzp5Km4IgDTxwjxOEdrr
	 kXzWFd4TVQt8ujfj4UMcm23EWT7B4cwyELBHA3+0MmnlFwbpu7JH3AtznUlEImzW487K3
	 Gppc2VHiQHlmryV0PzPjjd5sHLQ70vKgLc65VtYGH6ndU0J7M6Bz/8nQGwmYF2PjAueNL
	 d6SXKeWJNLmvANCCiIUSgWv6cmpqjX7g87qyiZuAgy07mM7IzIfxMvjr0vc9/L6PEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iterationlab.io;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD3606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iterationlab.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866c37181a4so460625a34.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:17:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312656; x=1798917456;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
        b=vbqxT7YjNWE1XvYuGbLSX3LOO5OAJKI40S8SkhLNAIKeYjjpdke9splncPVpT9VRor
         zhQaG2r+GTyCG4Y3uA/uCabBkw49J85GmHAXDr4uHgTg0aLUAskUBcgRjNQO0ptUqz4k
         kXrM7FGWL7yYJsrQVoIyBbVnvc8Y1KG94CkPr+ttkTV50OPLaEO+bTojBkBeJ/D+7TQP
         LzpDo2H7VRibWpyEjKwA4icOOe22im0dGA5e7IdZk+mFfvXnxQHNNtdx7P4jOdDS5yVX
         E32JX87+5OvRz29zT/M4YvHELCOfrTRGgi/AruG8q1v5OH9PKlHXx8+aRUWdgjaHACI9
         LRfQ==
X-Forwarded-Encrypted: i=1; AL+hErEs9DhogLoo3ZtPlM9OgIBADOhfYKglkWfDkNjVuRLxRJwVZv5eI7rLALffvPIYlZQWI0ND4HDooHyJczAxvuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnoAZg88oPgu/99kO+o/A0ZAfwzsLYBZMAwHobTWOvL6W8Zeoy
	AS1oDAxF2z+14u7hIeCyIxHKcLQAQtctBrm7bUjUWPCOyg+X05SgMrXd2V6xwoSgF1A=
X-Gm-Gg: AZFdTZf+grikn9/ucWbhBynfsAVOrOMoBtsCRng6oS12rFtcLZ5x2lkWlUhTLbvyesF
	Rft0NG00o82QStwqgckoW+KGuZEMqp6KyL6xxz1JO14AfRoUehLW+FxjXOWdrYu9uM+ilpjPuSb
	r4aWKzXMY5sKSnVzND7+8M0gxGhd16E6kty2YtxgdvjTxHVz3Iww20mra1qxq9QI/5l4IhCJ2rG
	W9+eXhpw9TO9/fc06AAXfyyDLHiBHb7rjtINIGUcgWhhFFZuT3PP2Coq9MMU9R6/3UX4GmyjsgK
	Tty5jYVB26MmsCmqF6mih644xlptT/7J1ccIPwM+9v55jz/ut9IgD2F8G+Sin3g0Q4mXZDwN33X
	TnWXMXo0GI2aZs1ysnd+MeHFCF6dX+mHXA2gI4y+rZxaj+r0ezQxYa+XcWYdLnDVxRAySR9lxOT
	9jHfk+VN8Bar7PidigEE0gQXq7WkN3q0UQ/kn/TLYIY5GWiaIyxdCzha45UV5FL8BWGeKGFrwZh
	OryPdFtFoiWdIO1upqXDUuWnwTfUS+NlshyyOmoh/kyB8r5q53YPH4e5mgCpNcMrH3UfTETrJ17
	K73ZttbpMvjkB8AVTs0eNWzpfshGYY/OKLc82WWT5ScxrOPIuiQnV4VgMWoq5mnNX9l4/w/+N2Q
	/r4CfAR8xo1I5duevwyaozmDiv/6UF7aJaDGkq4g+SDvaO60MdBdiosHaMTCvw+M7cTZppNah19
	L27C0cFtA=
X-Received: by 2002:a05:6808:c233:b0:572:61c7:bee2 with SMTP id 5614622812f47-5899b58ec58mr11876118b6e.1.1798312656356;
        Sat, 26 Dec 2026 11:17:36 -0800 (PST)
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com. [209.85.161.54])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm16579684b6e.11.2026.12.26.11.17.35
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 11:17:35 -0800 (PST)
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7401ba7613aso852308eaf.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:17:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGElxFVf8JLPoSwjauASEDqv27OGXLZNDj8AEna++KtJgH7wusG+bB7u1TNmjlqtsQNZ9pshvD6mmU94f9a3yE=@vger.kernel.org
X-Received: by 2002:a05:6820:5618:20b0:71c:56d0:be8f with SMTP id
 006d021491bc7-73ac8df15b2mr8367136eaf.81.1798312655372; Sat, 26 Dec 2026
 11:17:35 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-3-aaron.ilift@gmail.com> <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
In-Reply-To: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
From: Aaron <aaron@iterationlab.io>
Date: Sat, 26 Dec 2026 19:17:23 +0000
X-Gmail-Original-Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
X-Gm-Features: Aa3M54pwItaseE2QyZ-Bm65f4BWVaQEvffHTPFWz48VthftJtxzmFdHAiiJqzew
Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: "T.J. Mercier" <tjmercier@google.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 26, 2026 at 6:38 PM T.J. Mercier <tjmercier@google.com> wrote:
> > +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> > +{
> > +       int iter_fd, runs;
> > +       char buf;
> > +
> > +       iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
> > +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> > +               return;
> > +
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
> > +       ASSERT_EQ(errno, EAGAIN, "errno");
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
> > +       runs = skel->bss->runs;
>
> How about adding a named constant like NUM_TEST_BUFFERS and doing this
> as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")
>
> If the retry hit EOF without resuming for some reason, the test would
> still pass without it.

Good catch, I'll add that in v2. Thanks for the review.
