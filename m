Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146391;
	b=uOFhpgPZkxaCfU8PwA2RnPZJEyD5uSSEx8zOVPEU9ttDnHClD1sLe3G3AX7WM8FdHQba
	 s8I2+5pFjDG6D47s5yMKe6jmzNyi5E4ButQuFd3QjIyhbxXlE4c7YkkkQILUk2TU0fPbN
	 MY3yQxS0nU8IPfCQTACrt5iWDmonUpmTyvU4kXMSRpkQhY1hqHpRFSbpxPzZl2vNnARKK
	 fR8wayqXM8BvarQcQFRGR04JkaiOWUmO1o+vU+4fKWmySm+V79FEw5dcxEasDqQtd2jSX
	 nECk6fLa3dUQjrzw4k/JmsO5Wjjvo9x7/SAJ9hJvhlUTol6O0SpK5UiNVBggQ/wzZGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=K8WWg+ZLQokA/9qeRYbRCRZIYSjEC1J9PIkDAtYB0aKYPuC+6EqO+57qsBo4FraSWesn
	 G8NRG4XHd5KQ+lS/OcAJx6Sc5PzRB4G6lsnFBrqKL71CmejHKLAkQhyCDqmpfL0q4WgJL
	 kFLYzNO5dPp4mZjjp1wlcCP5raN6FBYEBtcNHBzz3+AJQmaRJaf3nXRWvIrKkyw0VZPPm
	 +pSw0AOdmBoHRIfqeixUg7oIHHCS4q5FCXgZfxPLmseDMO0JGqX4YiylcKx60TpQUqePk
	 sncr9vgaQr5Mn7LGvdHXCldC3Pjg1nAXDJT2+YxCr1z9FQjOeAV3ldB4S0G9F29TTjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F79606A327
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7nEK118113
	for <linux-kselftest@vger.kernel.org>; Tue, 1 Dec 2026 09:33:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j8kuxy7qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so8388401b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=LIpBxfGE+J7XyYrnUli9L+YaeqqW41pmsSEot5FOAweq8npEmhQPbPigKQarbHnJXk
         Xkqp2+jddGoNF6yPdpIBAPXB3ZeIitwr1KodWIfbfv4CkeGVIGuVeeugTbvw3goB+yJi
         Y7DPVHBF7uU4Xh4xQzHTgi5crfhBXNyYtG0MhFXePGkiL6Mz4srWvSI0maLeg1rGFkNw
         gE99lSx14GeyjeXRz0tiCm3vSCTQ+S/rTyG/wNHdN7QpQttZ0iHhTmDSC4FKRY1ZLqZE
         gqWTiOxTmmAYoobZwrQO0qAc5TqDzlckiMxykTGSpBFMhHezI1E6THB+WWXas8j6xogl
         s9+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=9NoE0v8SQ+iO4psLOLkX0r+zw8PwKcnv9OEG6nWSyGM=;
        b=Im0XTbS5nwm4xRMhbcW2Gc/CF8z41SkHl62HGpUciaAlGO32hiAEAGScQAaDzfXfmb
         ZJHQxF/okze4mGdrWmySBiHlTFY44nVo3bQ/66vEga6EM3iJdkPn/ElLOjWuJMbLVB35
         p4dIjCIrdst/gj2LNUsm5BMzOaj/c5B9ANmL1bNOxgFL8j+l4weSx0QOPvmjVuQoTSIg
         qOnJz/UrtqDSovxuenLI4VAAfjzMF3OAHjJYCkCbWcT8rDrAtOKaDV5eXAQifQFQkhW6
         L/xjqwBijUUFEaxLjKpQiQOoPvKlq7hyvLo65pAaFTGsGQ279JGN1SMsmZgIJHFIHD4Y
         4xHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=Wgs6fVGoD7LTyQnwkRud21ZoQylrLEbGORkzz3a6l1xTW9kc8n34Q0YQ7PYMGmZMyg
         12I0FH04xZzFyF0C+M8JEHzYL9KTV7Bp1jdadzMI9Wsb0zm1lZv4OqvJdI2/l2y+4G3L
         WUzhb3VIbMXyLMrqVKclQUjLsFd/ZN9P0MyNFrFEqUokxhGw9f6ZlY5Ch69wF1adYtuB
         pFPmsT++Us0s7njjohTd/cKxW33KdX545iBC4b74B/Z0RWhYMgCu3OF+7fzTt6fdPXw8
         +ncfqS6WgqaPC4G2/kx22Oks0V3p/NTFVoIDV8zbSwuKKDowRzndmhOE0bbMZlPCIHjO
         7w2g==
X-Forwarded-Encrypted: i=1; AL+hErG6YDIY1HXzY7Ep79PsmBzTxeoOKzJ1Xz/zYyouowqYL0DxQwV3sZ7jXVMznc3HLUtGw2XDQYPXBq793rJ/dRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z83J9JCwYqU7xotyelznUkt95M4QIb+GYa3ZK95299UD/Djdhj/
	srQSe1I0eQ+W76rDDuG9UNZREmQLUFWpJqITkc3jJjOu/ErVkTSio2te1cJcg19ROx8cU+OsrbV
	Pr3avb+kZionXTYB7uT7e8OrDvzUAXGYE9+xE+xWsnG215+w8I4CBn23A6PK5LDzyo0yfXAFzcT
	2oyuXAub4ilMz9rbaPWOcYPv1OczTiFRxSPgbQ/aRAuRs=
X-Gm-Gg: AZFdTZeLGdyx4Q/No2/DWt97TJIabuGLIgcxczm2+LveuUKmfBRHW+as1YWooevKbs6
	u0DdM1TvKmOC7OOlQglOJ/j48vaWr6UcUQzvqffSRZCQQzwbI9rjieTFvTgMNNFXhhq9zqZOrOp
	P5azMsfgv49xj/dcEA19fwBhzOu6dE/7AoGeXJA4vsWM4vUCd+ZYthwDN1JDMtHTygkTKS2F/A+
	ca54aNDtgZZW7IGcSgynBzJf9rV0PFr
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887540b3a.12.1796146388982;
        Tue, 01 Dec 2026 09:33:08 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX84FCfVeGFlrP
 RZqyhyIm5af1qltgsmtnqsDWzJThhbKbdHxTXnCd5PjqtTMC0JnnQ+U3slhtT9JPHToYVb8TiuJ
 j2VsixHRiW1Lxqyhho9skESL7jRszyk=
X-Proofpoint-GUID: 70UMKiJqrTVORoQwF0YccJYIJW-M2Fa6
X-Proofpoint-ORIG-GUID: 70UMKiJqrTVORoQwF0YccJYIJW-M2Fa6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX55D5nUuhDawH
 FCI65gn8DmJ576sPManhO/U1nOiPV0euSp8Zz7RcnqRguSYZjsNQgfddS3jf/lMZ6RBNqxdtFlZ
 3u9TV6TZmY4BI2UjuMRvumcQ7ecOwq7aTo3eF/wXtRe2rTzoRrCpcQ49BlZVEb/zxVW8JBlXOfI
 7HT3KY+VcO+va2Q97KZVZKi9MbyD60zFFzE7t2EEJyq3lpDcRqdcy/vRnfbjJp2a3lb7Yy+pIjO
 K0JxBtvexDZrmA8jwiNvneMLZlmKDnb1P4mx9OYFQMgmIrVjAKJFhP4n9X5j6nPwNZ6TBfdi43w
 p5gIl8aZYJORBWvEjBgkmwnKTtGiJn3wwdvFkykJXq+A6YRMU1WesFiuLau9+t5ZpSxcnhdOZcc
 UopDrvArvf6bEmn/qO7J0sRTOIH+JlPNNx3dyMs2aPEHElhg2WohQnmnlihcqy9bKvFJZ/HJttY
 bjkD58IejIUpTAVQvxg==
X-Authority-Analysis: v=2.4 cv=OOyyTiaB c=1 sm=1 tr=0 ts=6b0f04d5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
