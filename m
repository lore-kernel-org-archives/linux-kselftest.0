Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353550;
	b=CUYocj72fs4j0aVdcexxI2IJGIAo/EtqbBqnijHAl02BTOOFMj401Ja9g6o4bC/Trc9I
	 319tiEEZJKsIf0xBFk3dBwTXsX9rRANArDgWPb2aeSf7A78r/NEXcNNL61z/jvK0Tu0vB
	 +QCqIg9oxp9j70MrhRYtz47rDOaGDWukHxn7y89CnfIc/MKbZScuvHDgGMPa4MxUNYPyy
	 p29qLyedxOpBEG1ZDGnEwjwSXPRT45+r6TA+f8cuRQJwrWj3cRzKH71NwwESSJxgLv1rU
	 sjU2xo3fzK3+MdiSr1kSrqvjBmbVK/7ZeuVkvBFVDEfjmuiJuyE7WchQb/krNAsweSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
	b=SxPYRBCEc1zZ1hYm5kmmMlOxfii2UeorYMgVjjo9ZcBmlvjWYy7D49w+Buku9d2ZAk6R
	 gAo6J0ze37GUP2xxVMo5Lb2J6MeWg9FbbogyO1N8A13SUo4R+5ucQ1IqjIslFNnkDSKM/
	 +cfM+yi8XQPGrNP9FFVHvQ9LbPWEtxlWTYX2XOi4RDdiRc4gvnqEeRppVzcMxMoR2RAf/
	 skbx9xqEGU92AqK3mpiG3/asg/h2h9mwete2LRVIymDlUV25wFZPNyr9dfZtGn8BgTEOh
	 QTS/4gTe0F22YZpIlyptc//5pFlKlhRHUtugtRfk5aK6jMEUlBn+aL3+3sNmhn7fjSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaaap1sc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0917606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0917606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaaap1sc
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so2536775e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 08:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353548; cv=none;
        d=google.com; s=arc-20260327;
        b=gMwnm6Fo/q/6h691al3so7Pya86FprL2blEBhLnT1IXYEVmRt5MfmKtd+RJz+NSIfz
         q8cEh8ospSVtyY2BmMKuYbWyUgLIDmw82b4YL7qnX1HpTWb+glvXaNHk6oix1arpjR5M
         NLYk9sC/tKhISHaMaU7mr734k9buMiXATupCBJWMM4l2w0pjUzpJmsVTKS9nWbspnPeI
         Hb5ay3tL9hynno+z1535QsxgtV94O/NTV2mbzwJXzXPGJuSHXJ1QRdDnA6tjkDN1ScF3
         h23SLbcOpi6J3sABbEMAxY1NlJwsQewgc4vHFeZ4twNoVpRH0cKRTRkbjX60mx+XCnNI
         Wh8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        fh=GmgfrnjusxkjvbVA7ThDVLNv+axCa9vl/+rBv96H6e0=;
        b=VbhFI8HUjSds2yBFXZpXsOyMq64pVy9EKU1+Lkeg+lLueNS0LpLsvLRNYGvRY/P8lQ
         gWrIwVXDRGL1d9iMXfOUh6skzUD8oaKqSVpFnwuYWGW6WpRuWc1K2yd4aahhEtx9NyGB
         S/ra6eHtm/fr2n68nu58R+D+nGRvL44LgBTlCmC7MafWQdwx42LLqzVxpmlAu6muwrOV
         3UQtVBDpEtCTQ6PdSY23VxAHCVC5O2bnusl8ieJtxnUq+CWeZ+bX+HnP0fCJUmDrttjn
         2wqjiUJUVnC8JmgdleGwqqFWeMtESdc6gl8T/kStIe5KDRuqkW1tTfCl8gBEn92SzN+N
         bxzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353548; x=1797958348; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        b=yaaap1scTCtJgwggNEiVagyJ5Y1aIdNqqCCxh1tucd33Ons5EWY53H2y8x/5mmdzRC
         1htAsq1m+19IB2dwshhqr8NRUV27Yd9XGAYbc9hB3Hx8dfABe8xl+OsKNUt6zgf/WZcf
         PqaUhhxa7hGdaZKh0OuqFITwCi6Yb+RNXj5EfI+owef0H8syjuj1QqEmeFcamrdQI9wX
         VtJKShYi0xbFljiYxlS+P2NakegZt7ZFOGtQAMlWdPxm/R8L9QCgnP7NoKb2AJHv/7Z+
         KHZZo3Kqgey/O3BNI3RoX/ePmS7dKvy+gZAuyuISdHMhOOxbKtjaxTj9zaYRZqlz7QEW
         iATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353548; x=1797958348;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zANxctTh6Tzl4lluyvxvBAW539SSqg1Netm+RIOfeXM=;
        b=ZgmLODo2EbkSyclmtON1i7BElAhIsUxVZcuflOnSo/QFKRHo6H1CO5tQQ/TxMRrVGp
         YZ+Q3nyOc1mNlhP4Bc2GQCbVO3IUH0aMghznY7uif9z9FNCSeQgwKOW+qckGPXbDbxFC
         +AaSza75h4UKdC3gjdQdYcmAwPkEwjaW5u1un/bU+vG4MGUJ1pdiwFgGBJYhHSx2IUtG
         1wmz3syDp1xshRNPlmmC+UBC+L4BuV5SDvDP5SXfR9vLAfJZ+KenfJEpPEAyqFiY8Mlr
         lPhjWx/Hc//U9dipl0edffKLhT5HDqUoMFPXXIw599b0uCk4HDj6JLmwf8IEQevRjLxu
         MaAQ==
X-Forwarded-Encrypted: i=1; AL+hErFiwf3r0lcReqZzKheubpDAonFhiuwemOavU2oFrZ8/rt9vpYIZSm4CZiwuKYTTn5TYovyKwMU35UoX2PuxoF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIvfqXi8/E93jAmPAuo80kuDqlH9oTbO2vT98dN3wDmK7tTC9z
	A+9k9DypfJCfRziTxfuveDwhzqXjV4Dgo9rLc9IQ56v4eXu1pG65EMiszsBpYZw5CTHv16jH9sV
	oKI80HZr+eG4ZEOieamuwr3bK6njGkHs=
X-Gm-Gg: AZFdTZey25qK7MTIqX3LoigHT0/4iYtpPhil7Oyf8H97I9NS3h8SdegrBNAqy8mnmVC
	zdn7vlWh1EMbiCYdK7yCtJVqFFS4h31kZoy+dxqnIyO48hluBBhi3osUotb5uhrayKV970nS00h
	JUVsS2HbgzFLLKfRGbG2NhL4fNM/uRkzKKifuce8ssaD/BXw4fbkie9mV//sQsSFsk1qDBFrSGG
	n/tZAH2O3D70lewkizBB/GON6L/KUEbcBQx6/PO4nvAWQGGo5iW17S6nRxIN08PHOcmSnABJTs5
	xT0bs4UvyFh7PgDO5+ApaNpwdcHEnS+f0DLJ9tnIqx+WN+4tmCHi/+Oq/+kFPCw44qaK8aBZkfK
	ls5JUVCu7AfLa/etPERwQf+WU7wFhbnhnha8z8mnzpXlfKFqX6vJiL+4deGrvzgDESjT4i04dXy
	GZc6HGbLZjlHBrBG0/Eee5/BulGO7fD9E8Eat5gN9CyOW0sshF29/kYZoGmycm7o0M0bWEi7S7Z
	PY=
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bc368a5b6emr184024195e9.16.1797353547799; Tue, 15 Dec 2026
 08:52:27 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215112147.1966114-1-luis.gerhorst@fau.de> <20261215112147.1966114-2-luis.gerhorst@fau.de>
In-Reply-To: <20261215112147.1966114-2-luis.gerhorst@fau.de>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 15 Dec 2026 17:51:50 +0100
X-Gm-Features: Aa3M54qdFE90OQ5QS-P5NDNjITZtkIeTrURlVbSi1H4R0IIcWSXmRAHDyvTRQ58
Message-ID: <CAP01T75yGuBZ_N0=6SA7aFQNqFE1EnoQLwRYhUkBBhRfngF11A@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Reject a pointer as the offset register of BPF_LD_IND
To: Luis Gerhorst <luis.gerhorst@fau.de>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:25, Luis Gerhorst <luis.gerhorst@fau.de> wrote:
>
> Leaking kernel addresses to programs without CAP_PERFMON is generally
> disallowed. For example, the verifier rejects a store of a pointer
> into a map, the context or the packet, a partial copy of a pointer,
> and a pointer as the offset argument of bpf_skb_load_bytes().
> However, check_ld_abs() only requires that the source register of
> BPF_LD | BPF_IND is readable, so the following passes:
>
>   0: (bf) r6 = r1
>   1: (48) r0 = *(u16 *)skb[r10 + 4096]
>   2: (b7) r0 = 65535
>   3: (95) exit
>
> bpf_gen_ld_abs() passes (int)(src + imm) to
> bpf_skb_load_helper_16_no_cache() and returns 0 from the current
> function if the load fails. A socket filter that returns 0 drops the
> packet. A user with CAP_BPF, or an unprivileged user if
> kernel.unprivileged_bpf_disabled is 0, can attach such a filter to
> its own socket and send packets to it. The packets that arrive show
> for which imm the low 32 bits of src + imm are a valid offset for the
> load. This leaks the low 32 bits of the address of the kernel stack,
> of a map value or of the skb. In a KVM guest, a linear search over
> imm needed between 108 and 11055 program loads and packets and less
> than 2 seconds to recover each of them.
>
> Prevent this by checking the source register for pointer types, as
> the other checks do.
>
> Fixes: 1be7f75d1668 ("bpf: enable non-root eBPF programs")
> Assisted-by: Claude:claude-mythos-5-2
> Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
> ---

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
