Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406574;
	b=3Ksd3MYmYkfMH2gYTuaMtGymAmXlX9quMLTBLGoIlEGyvAYaQDR+J/WkxxNp0zDxZWne
	 e+n55uvDKxB8Cx1Wm9uUg4D9jEqUkxvb8Pshl2eeO0vB7uSLLEGIHyZjw337i90Hd5LoY
	 VqGf83Z/SZreDSf2dQNQLlT9u9t3oULJc2bynMQe6GLdqGxZ3LdulTPkmODb+/++xUSo8
	 Fp1LTZSe9DAaM4Ljsa6MRImeUMhuY4EMBcSmsCQ5RRFJNGIkE0PIqDElgrXt7oWBOGQGX
	 6luazo69q4TvL/c/ZTxdyLuYk2Gyix3NTwdfx77HFSsd4ltOv8tIZ8h01H2A88TSwUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
	b=KaKJql0gq3sLp07XOdFC59h9Q1wJuxmvdWeIJA2Lf/8XacvfnWKo01qiqlHfiDPsRDlK
	 8LC+cv+j+YTc3bj9ZxZ+P+NMwZCwzJe6dCJUhuu/D3SFVOQLWNGvKKGZOhQ4arGxnw83h
	 VsgwCLTTN1CuEYd8q5gYjj2EtJo84j4vyn5LJv29ctgh2PgUUHC61/lsah08gnGdL55yq
	 0eWHG6Av8qNpaoL/HZt0RsFaoEM+NafxKcYTGadXB+rfXkju2pLvt/lsfD0JxRZEVm6uO
	 7OTso6Zlenohn8dS1RYSztb4pdkN+KW5pmBlTesEgsgziWB1vhI6qig8ipFDkho88dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9872B606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9872B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a018493d57so425e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406572; cv=none;
        d=google.com; s=arc-20260327;
        b=ICLX18UZJBo8I79JR9y8ihq08aGOtnYjGUNvcIk1o0BHUj7+8qvuiFn+neDD329ILj
         r+i0VlUZQ0PKkLhFeEwa6WKKAyjOQBgGILnvEMJWv9a6Ev6hp2Y29ME4nKBh5bf++dVA
         08pZzulPoc2krQaOHeblrV9kmPxaUDXt3dXeVsslvlSeEvLXDO/9fA21KCoYjECSVeJj
         gJPkmFrULcukyubPhPVRjNJMX3yhPkbLfCKamvxih4f29CgyNPbLMy3IgMqbtViRDHZb
         igxIRxxxV4uWRMso+GBKWZFHos/pXkja1s7Ieff6dMr46wYrt5kZtwhyOW0/z6NEjiDV
         Lqog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        fh=8lmzRzPP+m+3NzPyvahQ4xgQwZm8gsS6wuOStBRLQrs=;
        b=OWSZv5lISFl5JMo/o5hbg2yXkk/dux0AsK66cWmK3liMnuQ4P2pv8sqp2Ah3I1CZ5B
         LMf2LJsuBFiO0HHxvR59riT8qGeQYLgwtRqMZsvj8OJJy5CB9tie3A26wdXveJ8X8Ov5
         PLeGvVFiNCwYAnvbSQCCf1j4WtQ8oezSmtS4k64L9ZhCRf5W5Msc1sJkk1p24eMVQZO0
         3k5CYLrUWTM1HM9fwLCLmNSrZmIg/rEQdogdjt7jInYie1fknbI2Lmz2zBcLyH4fHvab
         zixRSjZ6d24KneQwbIvHvg0k8Zup8iAYZWOb6GcFTDGytndADJ3HXFOtn+Yy4rU3nsUN
         sdjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796406572; x=1797011372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=JRIyu6YrZJiGvngni13OsVWWGAEw7httbUqk3fPMeW3sEHD8YvMXqhCuYlNIMndRRA
         t047jut8vrZQm7ul5mt2PgoCHyQvx7cNhD1AW3WeKIN1PSVdLrixp001JSQw++4s/haq
         YvmTZyvWl/muS5y9SOQkDFLqBEXSStxFle5prJjy72NYNGlO9qvptUdFVMJQ42mffsiz
         FEXV9aHYY4I3i0og7rvBgCEnuqdOkAbhnz1U2UlgSkqgcEvsN2bS1Bltee/jQUb6iN3c
         wQfJie/vT8GALDjve4RsJikM6qc90qpjNNbYRWf3Fn27r/VUCzhwsiEB26tyKoMd7cN7
         XRig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406572; x=1797011372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=VoZZaMavVsPpRaSdK6AdJD8uFZVyplWFchBXXzvX4aWdVcuvn+BvMacLve6HtWZzh3
         BSypXgeuyl+1R4JePEem21UvzbMfXnlOn54VMzSTAJg8HKfYS29Gk/oP7XVm1rpuUElt
         9QoRwfOMyb12lJPErxCoJbxCo7EFcgBwnQM6n9esliUWw2GU1tin+uGBCYrB3Z8ueP1D
         EaIUgH5aXKRwvtcFAXxr4GUhGpexrN/kn0AXscItvJNpDUOvxctZ1awmEeT7goBzdm3Z
         WvOAX76MGA4Sewp7z0dBuS2AMrQY9ynANoELYDrUBlGmZKxUIMpkwNqSE4pCR6zf9O3V
         rs5g==
X-Forwarded-Encrypted: i=1; AL+hErG7HzNYwy4RmJQdjC2kDNZaKVralWvq7E4JZhiDqrajWX7b2lRTqPccjtX9hUUM8wzltqpnZ2KvI3suhoaSBpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p5lgc6hK/1wa9n+ao8j8J1Mf/2ocEAf6DdhB4k1a+BvGYWXLn
	ozcehVhGL+MUnz/GiTNIu5c3WjBPjzXg57enwTl+KWxX0vv5lQr0uazliTHF6MI9mXTQ7hgQuhp
	2tYMITYGG+bvld4S/c59OC9IKt09SDRvoSwPkgySV
X-Gm-Gg: AZFdTZetycpLT+JJOwEhTaV651V/JZg+VraQLa/vwyZ27ve15/wk/6RLUp4NVz/V9h4
	WkJMq5tMZA41B0Rim2Apaen3QC1czS91ykGEPwcpaE8VKXrWx5PMHlqsiZS7AHKgIoAnt4W+BWt
	EMa/vBEWPFnhBTsTFTnQLDP+wwWseTN/gnl8O/fg0cvscG3buhrI0MvLB83eSTxXtyn5rbEIdI0
	/OPg9pAgVMLuNLpVGhZWZxk87kjBcFuF4jQr7C3yT7umHkxnxxgjsHMggHzWILoG9GMZV6t6QeI
	hu8MicdiG+2gKovZcgYbrKaMqJ3O7Q/hoyYeqVbQoMdONhxsP04P1Xhz7e9NlydSC/yNSB7B1dE
	eam2h9gbkgqYgRoT4tzpTY/WAuaQ4QmITi9UhKwj30prfAnj89I7aG+PAchzbq5chrGRH94/qEr
	e5kXqWhbTgi3WkbQ==
X-Received: by 2002:a05:600c:56ca:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bbf108d33amr52105e9.10.1796406571657; Fri, 04 Dec 2026
 09:49:31 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev> <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:49:19 -0800
X-Gm-Features: Aa3M54oC24xvby_64ZhLriKOADafRpMPkrBTO3C0oOodL6DPGGJjjUnl0zp6pgY
Message-ID: <CABdmKX3RoRrL25TLedNf-y6J3kVrSm6ppho1_t0zPSGGzx98hQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] selftests/udmabuf: test mapping a huge page backed udmabuf
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> udmabuf maps the ranges of a buffer that are backed by huge pages with
> PMDs, provided the mapping covers whole PMDs at an aligned address.
>
> The existing tests of huge page backed buffers only map a few pages, so
> they never get a PMD mapping or check what is read through one.
>
> Map a udmabuf of 8 huge pages, sized from hpage_pmd_size and the hugetlb
> page size so that it also fits 16 KiB and 64 KiB base pages, and read
> back what was written to the memfd, with a different pattern in each
> huge page: through a mapping of the whole buffer, which must be PMD
> aligned for a 64-bit task when THP support is built in, through a
> mapping at an unaligned offset, from a forked child that inherits the
> mapping of the whole buffer, through a buffer that starts one page into
> the memfd so that only PTEs can map it, and next to a mapped PMD after
> THP was disabled for the mapping with MADV_NOHUGEPAGE.
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
