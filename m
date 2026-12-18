Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=g1GrrVgvbjU9yV4H1f7C3rH/Uo5T408QADEuE+6OoQ/Knfq9zh7uFEgHewRf72rX3DWg
	 s9noFrue+9p5IQETBQNhWQZH7avOaf7zgWsLyxIaogQGcSWP67gugUQmowSypi2I4iV6q
	 z/3Gl+5v6Wbc84Qfdl73bC1pRKVOK4VO/GUSAb9X3Ehrmb/PQATFE5iThcDnn1TMRvYFI
	 S/6qAcVLRH8pFCHs1XxIFQE5QLSDw4ZaPQgsNoWyyM+L5NEZoj2lSP76v+IzvKzTs0xAT
	 l+HhlSLIu7jFSBPLsOPy+exIiiOFSuVDfSCGMVuiqwrSPmfcoexlOsNuxD3fjhQrx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=hf/zmL4DbMpm4wmdyTXaGHRWolb+J+If8oIC8ggOOQCgY/txSxTn0dAJxubvS+kD4l0h
	 aDsMZdhfFs4StvMCZz0EbuYlYVZEHSxi42IbIV4U2/5MwedpgI1f5pYtSDRPXxiRm0Jbh
	 YBZV3Atvyh0cjHWPk8dEJkVSn9OISqKZtNjhaZerllQYYzHXemZd+yG84Nq3XieDSbDLe
	 zuDA7nsFigB300k6H1CoMC2aYAgLX/7v5NmXZvJLyxAmkbagqa+Uxv26fa1kBFHrUwaao
	 q7QKORUttvt24Q2t18gNV4PrE0goolZqRb7pyxx9rVP0wl8ve0LWYl+OznBLy50rfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0AF606A684
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0AF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559e9bf774so339600066b.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=jRAUsm9mK5c1gf3WFN8IyZyXtUGAGY6/5/v3KfuR24NYkcmEgTsVNoKhO5AGpyvLTK
         zHoDqa1u2TXf2XbkAbfRxiEJDh5C7AnNxvnZ9TRONQNUJLK/ddnYhv5d/wkNfg5fI8hw
         FEkRbjSz6SadSwCrxoeEI9Puaj4yYyjPtdWk9ZcGImsqUiEX9UUAUBM0i83+JXoLV35q
         491wj2nhLg+mXokQlRW5xs6zZq+sJTOwgSBVqX5txrDbncJCvcRaI47WsI0XMHY9b/42
         Ted1TjKlSYzIFvlN2npLko3mNzDl9n2C6iDYWjNpWuqXgNSBJ8Y1VGCGHWMgCAa9pepB
         SdgA==
X-Forwarded-Encrypted: i=1; AL+hErHqhFqsDQNSf9pUqfQNu3x4UjJT4Aw1aRH+DLiDmH5XwH1bTfWn/X13VEwSBbc7qtdoh7BuxTTPDH+RINkn+CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqA1Y385mTFi0tlr1lroFy57E58t+IE2xH93m8XTcHFpe1FIuh
	Es2Mwr67kZ8fgDup2/FEFPPh9jT7EX3PhOLdZSKJ62IZYqzrNTkGQyW0LIRm9KgIdR6T3wu3CYT
	jDDsyP5M=
X-Gm-Gg: AZFdTZev/zuue9cDac1x/6RW2hb125JItc6/yWFeJVh8enPpTnmKi8gKYFn6pdwdaqg
	n27X9AbSDxkRuYqpDPmmc0m7nMCV8x60qaznHPdvAYmeGJZUbe8rDVdH5cPEy56z6XnjWVJclso
	y5SGZ4aHNDeEdgFQUDSVs+WTAoJZrokotAWAdjnfU++iyQ0VBmBNRIYOfafssAL0ggGhPevXfjS
	lQZ371ZWDuAUFSZ/H/zVgJ63Kn6Pr68rr4E0EbcprPLC3uVu+aDtzYYyROuq3r+nhHYPIKqi2as
	sTNdmwNgqhHd7f6Az6Jk3SlW4k4YrEybbV1p++GQCIssXYg7/Cuq9L7hK3+de3RBh2ryMAxgTQT
	rPDqytqP93N/kftPzCy8nm/200mGOE1xvS7lT/h8xG1g0VslzRTlwQPoVLha7/sH1TA00FmPeIe
	Wc1w2GbJHfBlbK7gpjqBmaJ3kW8/PSMuxx/WFJKKiFCxGiAP+1s2Ulkfcs/9y9/fGJoQ6TPmSfM
	ZPz/jBINQ8BKdQNjQP1x3PlmLQL3RTnN4800WUfBFKPlCRBH7iB8psAPdqO/Wj8uq314YOjODbl
	VzqBoclPYrMwn559uwWPjFM3E/QaaTAknHHH9PGWP7FTWr6gwyC74RWmmooodOSScWtO31jnkW7
	7HqgyWo2mfuXk0u85pRa80ZwL
X-Received: by 2002:a17:907:72c8:b0:c52:7182:a6ed with SMTP id a640c23a62f3a-c56a36eaab3mr528988066b.30.1797628341078;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com. [209.85.208.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm292413866b.14.2026.12.18.13.12.20
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3068022a12.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaE6mzzu9uskelCAItAcVZvlNUjPyvPVk+ep49g+6H6JFGd1/CicwYNhSaLD1PZ/gxefpyVNnqF5DeOA8V8+M=@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
