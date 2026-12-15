Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353569;
	b=pcFxC2QQNuoq6U6c679pB8b4kVztULRYxrOjtmK8cNkx8BKgJAQgd6gOxNZUpvLjgwQz
	 j8lYD4M8Jns3c3WR6UDyEpdXi4sEtJ+MdFTteuxaRu+Ey9fR3GRj9cWupq7q4PKHuEKjF
	 uQGP9SFWNJGD73m5DWbGaHPxxn2N/NOeBAxkOOMjeHJZxKQXtzV4mH2dN7bsFWYl6pga+
	 KO3o689OieNidM2VLwM6BLTH2HXVzI9Hm2crow5KNM9evuSYpnh+iHNMZD7BCTTfiXApc
	 9lIlH2NJR/quKTwvPPUU7XFsgkKNRgqi+dmT7JyyhvbEdHoW94lIR4209oJcsv4bOpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
	b=piJHNIirr8JDjO0GTEvTNlVnqdKNRVmq3VthDsg9L12ZgwskvZxjtj/NIG3xLyGMFOtZ
	 EtA7olH4xoZvvOWSeVgs2f7R6SN4QTuim2K7MRjV+lA56KRRdWNSgKQp/FrLrnXhAR24C
	 6DjUtIYFqvvMrMwtyW1mIlSgVftkr53xhIa6X9R36YpNNlLy2fNOT3he2aGemiPdfz2vt
	 ZyaH2zfaFOohJXZ3AKI70ChY1GXTIlZq+5g44EcppwZRl1aNb68u2SNhCzGqzP1IOAjWh
	 /FEfs1RQPcgMzIZ5eF3k1ddCd9H8bsLWJtlql6vDydB0u1FAuRd1KG5AFkCYd797Hww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS4WOxGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.65
Received: from mail-wr2-f1.google.com (mail-wr2-f1.google.com [74.125.225.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A53606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS4WOxGr
Received: by mail-wr2-f1.google.com with SMTP id ffacd0b85a97d-4a2e3f2a10dso275005f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 08:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353567; cv=none;
        d=google.com; s=arc-20260327;
        b=NXFO+ZmPRyaFAYxgUgP3MukiJd0MACw1qz21JtNvwMqxhCRPX2R9sWzFrbuwN8QTai
         +Q3VAdNa44Rv8AAUJMAImpZYaSVHonyDcIa46hni/BnNeidtvh+cYrrnDPOFzxH+1MHm
         MTITNr1PhAkoGvt+YtxtzMppv68JIsYw0Bly0N9b/9JgwJmRTTmC8iB6vU8PzezFZCcl
         YwcB7vP3iG/ywmGhHTvXEh5TaGtuA4UBeVRbTwQYsNrkLNAMK0DfXsmbMbLU49ftNaRA
         WLrxKvtBRCFarvr4qu7eYxarZQnPItq0DmrdZLOG6L1EkBR6HzwRJLblipND2/yS0OP9
         I4mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        fh=dmH9GcmQZgdS3WELa26hWu2385/BTuZlFAaHj4kPiX0=;
        b=iOpyC0g8jgdwqISAtMzbIepR7DngSX16xtIfHgv4aBFkco6LOs7azJnmosiX8v+8Rg
         ZIZkGbAEgFmPptZYxmH20As7bYAoJBOWj0kQOJV6RFEENeSx+XYLnlNdeWZSRd4Rpw8b
         ixjfcnolM0m+kwwbOFUTv3PzX+5h4eJV90oTDZNg4AMrTRnpPWlJV4XiHCScCLUvzEYt
         opb24QfqM9H7YuFp0w5nesgBBlNaB1P91Nmx3AFjdrj3fe+ul+xHw34srPGKdJDg9l5r
         uUlyG1f2/aCE+GgW6trKN5uqF2/mmcOqugdcHfLkG2I2Zpvekg00fJ4Jb1ZbE+D9BVWi
         /WUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353567; x=1797958367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        b=AS4WOxGr2KmsUom27uFi7Yql5Tj1LdbPnBvhEFz60SY0oZ9Rbn+VbTYchi1NQXGT1i
         duJomg4ldu5I6HqDIFrVNjLx10EgEMDKA/GZfwXitan+eAmm5K/rqdcpwCEQj8BQPzuF
         jo9D6yucZRSJYa5dz60/XZaSLHZZyuUEpIS9I+jIKrECTAdPa9K0mh2Oredeb4xjf+0z
         a22Y057vCmEQeeanlVFJknJUDbmjQSAJUPFFcODlo9CtOztibHAtIPD20+L3rkL14c4Q
         UiZJCoq9qRoABo+kSfybMz+aNC7qohxmpjWYeON2rko6r67PZ09VGuvTv1ChxEO1kKTg
         ONVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353567; x=1797958367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Jo7ROn6mu69wDva7Tqqp+odORsV4h3y7qZ0wxiCPxU=;
        b=WA8aKR+XiAjRS+UUfs/BmVaZKX2OjNA8RyWTf7Yv6pHfBGF6H88Sp6ThUxEv2QVh8c
         xb6HEamGPODM2oRX16JiRFWoMtt/M46MXDPUhXMpPO6g2XziNXKi0K67mZId8Ca3l8Xt
         v7M6bzgY7D4yjauyB1Kx7WBYuhEO3YopsX1lj9YTpRb4uxrmOg7+9g7Hq7FlQMwnJLlF
         a4E61GmVyd4jGe2LmPel6sYOhmOfLJx5LgZbDK93DxbrGNlJhx7Jv9jWUBgn7NHUnXHz
         I7NzPt+Urypb9eA/S/h9G9ALgEdEwUoSi3Yli8q11o668H9UtUz0IzHZpRCY2g+Owdb3
         2BhQ==
X-Forwarded-Encrypted: i=1; AL+hErGVuvXL/9vOdvlkKGIV9YYvv+FZJHhWTM/60symOXe9/8HaqnppNGAwKcTojIQVlE6AJDqafuSsDx7H+khSWwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoYKcvOn5OAqocuCnWQRDM2W3fENSoYQECZ/mDDXjtFRGNw6ir
	sj9wjpmrShdOZog82va/i29rc6NUHBz6c1xNbjJPQ300jRZR538PCM/ukwwARpsRlwLC/KjyAsU
	6jdRUPdwR+eWw2UnsBiz/gdcMG02vE9k=
X-Gm-Gg: AZFdTZf4+I6WS7OCAfVZJ0ocPAuVTrOqQiJdM7zlqhESt6u8jDqU6VBfPAb7jJ+/lDb
	UmMqBi5fLVPJzYvuoc2jejf7i5w64HD6gT8XXCfp3e1YTVtF1fp5cbGB5SBYxxa7hNeXXVetXPP
	t3v2nybgKn18fh4Y7Lpa1BilJLvWKFesosYSOsNyIuuKocfQlwnC8IHonXE8WyndLx1aP1OmKp6
	q2nnbAqr13Tn3OF6OxLuojUmNfQ5brpDVrHQtpJ2dhK8gAIf43nN/kkTNvdesTzVPK1yKdqM1Ln
	vPRBwH+wd8UiEwIxZxQ18Q8VxW03lOSe+CQaCmey84W7CPvH8ZeZKzdK9vrJJezZBQ7G8IWpVu1
	yxkucDpPnYzUJWtqQD/9kO44RfpQVsdjkslPBuNzEw8W2oBkDYrokq1HrDX+zMxpVfuEyADNWX+
	83Wu93v2Ao890JsmsQX2KTwsEnpQ80TM8ZraXQ6dvu/Bs4LoW8T6iua13g8Jryh9TMxzdz6C/AA
	Ns=
X-Received: by 2002:a05:6000:25c5:b0:4a4:39bb:970d with SMTP id
 ffacd0b85a97d-4e921f24e8bmr5339533f8f.2.1797353566791; Tue, 15 Dec 2026
 08:52:46 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215112147.1966114-1-luis.gerhorst@fau.de> <20261215112147.1966114-3-luis.gerhorst@fau.de>
In-Reply-To: <20261215112147.1966114-3-luis.gerhorst@fau.de>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 15 Dec 2026 17:52:10 +0100
X-Gm-Features: Aa3M54oGBPjJfCvRA6J6MbP_tC6rKdfaHXQ5fsk6SzyqjXKsyyFHRMjVAiP8B1U
Message-ID: <CAP01T76G_RW-B1O5xoG4SpmTxwXVp08kh-QFuH1q6=Fu89X0GA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a pointer as the offset
 register of BPF_LD_IND
To: Luis Gerhorst <luis.gerhorst@fau.de>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:28, Luis Gerhorst <luis.gerhorst@fau.de> wrote:
>
> Add a test to verifier_ld_ind that uses the frame pointer as the
> source register of BPF_LD | BPF_IND. A privileged program still loads
> and returns 0. An unprivileged program must be rejected with "R10
> leaks addr as packet offset", because it observes whether the load at
> (int)(src + imm) succeeds. The existing test "ld_ind: check calling
> conv, r7" covers a scalar source register for both.
>
> Without the previous patch, the unprivileged variant fails:
>
>   run_subtest:FAIL:unexpected_load_success unexpected success: 0
>   verifier_ld_ind/ld_ind: frame pointer as offset @unpriv:FAIL
>
> With it, all 24 subtests of verifier_ld_ind pass. test_progs skips
> the unprivileged variant if kernel.unprivileged_bpf_disabled is not 0
> or if the CPU mitigations are off.
>
> Assisted-by: Claude:claude-mythos-5-2
> Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
> ---

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
