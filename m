Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759124;
	b=TQNQt7nglhudi5Su+7HwL0GUfDWN8Tw84j4J8dN55Bx9BoKOqceUh6gXQz/NbRecQROY
	 BHCTt+TUunmL8j3Pft4+/QLbS/Ew/zpp7QqtzprzKCs/HGLaqww2g6r1YhNv71yad5uDy
	 P/Gggom4x/LY3A1e/w0dbRlB4jTmiSKrYdugsXrl9eV5GAGaSYvGb3wTdEFEpS9W9Qvzv
	 /68XOG6TtIzbN6or75vEgLB0PHrIhDYJIP3eXkx3in2RoWqUo6YfkHCJ4cUW0nWf99yq7
	 XnAc/zXEkCLyj195dE7Q1BneEUcWgqcAs/xHqAyp0u8F9h4FICUj++lvQ7yJgYmODgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
	b=tvViegvEEf7Xi0ptWoVxYmJAvfXDrh+rWZ92bvUG3yhvsKdhBS5IqRDVKPTEZaOlCTX3
	 sXIVUGLpiNPu/ddff5YzJKFIkhHiFBAxhkdVXneB6z1vWJRyAU5ypKrM99vyv0kn7f+5V
	 +WCQPvaLkvIl1HCVw3WTrcQGsclS0NeFKsuUx7WTWgNxhw4p1SRFFYa4usk/kheEXW16A
	 2moAxRpD9NjlDJwGAEBOcDmQNz1HNRnbkckvlTDvRAUUg6HAs/R/xY0zkhdrYcQnTa4PQ
	 Hv2pybYVdPrtDq8RJ5Kdy9xQoCJdwKnMgIghHI1QdjXlLArLSzhqHMdnuA1pjXLLPSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=easxmOxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B996606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B996606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=easxmOxP
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ac798b8bbso64124eaf.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:45:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759123; cv=none;
        d=google.com; s=arc-20260327;
        b=DKls9d5UROLqUYHjp+TjBdO/Q4K6RaQ/YjY83OoZWaQ8QVZyKXMmKqmmgcnkGPjt24
         VFbxFdzHVumow+/JQcXF7RCmmOkqa+0X+ZB7hGkixjrgdf4DRLPbaJeaWXCzj+qWqvLc
         2jWbiVUozN+DuJeZ6cXesePrF1FAbLdYeRk0OEWFhvIb2/lRpeiLjZVz74fgDBYfYEVB
         Hu6N5nwpk3hbN7OnaRF+jVj52F4GbGDHu5Te93rnSP1sULTu8rABGXh4YvMpIX498NfL
         XcUDKkCzjLBciNP9r8XxIhDm/zlx1HmAAa+YHqdSnU6rokrQNmaz7V6u7OKkjnq/2RUA
         jGvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        fh=Kgg6kw3sqLVYKkXcDWiOI0yJ18zWOXAO8FFLBkYRtWA=;
        b=YoafFheoNMTdvnAyNGNrKDhaUSo5uWzDJ4Tk61omXFYU6D3tI7yLx4nzMZ8Lr50B9H
         W50oQY1xd5fkbJxx9XSPYBhtrY8/ydktNHeHd7J5joJ6MkSH/2CBhY/NEakEqL42IwkK
         DbSR9s6JdvyCfNPLKl6If3esyEq1rv00yLz7hgyJhwL4K9OKjkeQsqi5EnZvV3irZXzs
         Q/WGyqYrsmfD5OIqKkOi48oz5H/VbueSJGFy5fbwfC3Ofz2dp/BezZOtfRaDSFZhUVGR
         XxeLGHbE9/h62+YzIxcAxELX/uHgJaEo1JGBD+Tn2RShwGpSM1WxmrlRUKk05BZxObqz
         4lLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759123; x=1797363923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=easxmOxPDp5oPyn25QywUAFBCPswzhlvH9lFtfwRVIQKx0h2B4cR1poUJfyQAJkKRI
         Se9c08titGSc4MnhB9AT2pJqsfrhOXPTMeiqVgPcdHvgiC3ZjgSEEtZqRqOk1BNy81rX
         VfdnQXwtXXF4wv5chY6D/iTDYy1Gvh0gorq5AjfcgAOsg0EWMQe/KBYAUFOGjRuBhsIJ
         jzcX/CWRU6JZVnlhd3tE6/KyORNc86JUsYSjjsHDdHAfmKkBiAT1MeVsSPjJQEkV7HV+
         4qMuOciT18pJdoUw/ZjU8/BZfWFRZQJQEahStTMiEt75u145RZQwYWbJQ6kSrVAMkOVb
         6T+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759123; x=1797363923;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZnTKfTKb9uXOzv7jvTfH7BS8RHaIBIv7wXBRdiqddDI=;
        b=ePz+jV2fG9FOXIoJbIMe7rGnJ2BRwmy9UvsNdovcRBnZzHgpUPgr1MnzfKilS25Q1+
         19TB1oqNBl5z/ejR0/n5qawJsMrGV0vf/KjWjSM0qtNQ+q1kKL6A6w6jPoNzKxKnIz9n
         +Gs541/04Oj9i9V7GPbE1N/SNzNXROaIIudlvORpXgHtrkoOSciUsX0tYA/OZjcozB9Y
         H4FagALj7vbZ3Nq4nLfp00kojNB9w9uRqLmAgqX96rUH+FOamumznSLlciek9ZGAZakG
         o7/jsSNGL+YYo0d9UAfqwkV3ihvdnXqd/K8FSNJyf3ZJvXRUu07PiU3YlvO1RuweJzYu
         z5xg==
X-Forwarded-Encrypted: i=1; AL+hErFvR5zW89yP4a0h0ecp+OWqG+ohqqgcRVSj1w97u89mvjs7OaR0yax0uioWWKK52pQRBb0wxx5ENnjsiUf4ol0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y8jeAQrUOUDB4MfXRthoS9DiUwdUQeTsanW3J2tD2t483o9lP
	FxxLT04YFFcd/PbcBmLK6qV60mO28N2DETgxQ1Vvxn/nDxylGvrxIuK9i1mrhhsu5KvfYyLgEHs
	cP4GG+t9+Yh92W2L9AyN/TLC4Xt0SGZM=
X-Gm-Gg: AZFdTZdY8qqh7hSeymz8BWtkVJQPf+dE241xoRhSq1STo00Ry+xnCjEqKeuaJ7+h0ef
	r250xF06cCL/tlCuuGf1gOUPX57DBrieqRuIrgDlYsTKxjbLsYL7H/hHK5V6yaTefnYiDVMQ6pH
	eWXe0FGvMk2MeRxbkmbbGELVzic/22J7aUM/rJ5BMTyKRHZpsypgsJzfSoccidgy3p9o8esmwSD
	6EXh7gAofS8zVFjHnNjc8QXYZailnmfpNSs87LRE5asBnRlONVWAIbCkR7NjgZRdxALQj9S0Alt
	0S2fycyYePB+zuwbTCzSCPHqGAPEj0bXNwThmN1rQYq/vYLKkyN18v3FfkXnQqrtaosMzCEfVI/
	0Dy6aPpIpLuiVCq1jlDGnX9lAqbmDOUzzGHwtnjcIWrlQVIHuhbpMnS/KiQI4sN5NpR9udrCFiL
	99DkKS3yKlyoOZSik=
X-Received: by 2002:a05:6820:1c89:b0:71b:123b:9ac8 with SMTP id
 006d021491bc7-71c29c977fcmr452038eaf.84.1796759123469; Tue, 08 Dec 2026
 11:45:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:45:23 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Tue, 8 Dec 2026 11:45:23 -0800
X-Gm-Features: Aa3M54obobvlu_SbGWvaM6X10LrAnpC7cP_K-GbPMw4VjBla6s_B3EPOlMvpcyU
Message-ID: <CAFsHQ-ZDK_kK7WFdNdSHO+FqM9LnfejKNHJ70rmV2JGodkGVhw@mail.gmail.com>
Subject: Re: [PATCH 5/7] selftests/riscv: keep building and installing after a
 subdirectory fails
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Mark Brown <broonie@kernel.org>, =?UTF-8?Q?Ricardo_B=2E_Marli=C3=A8re?= <rbm@suse.com>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sasha,

Codex tested this patch on v7.4-rc5 (fe6ff8d5d675) with riscv64 GCC
14.3.0 and GNU Make 4.4.1. With a deliberate #error in hwprobe.c and
fresh output directories, the patched default build and install kept
mm in both subdirectory orders. With FORCE_TARGETS=1, both targets
returned 2 in either order. The clean controls built and installed both
suites.

One detail showed up in the default partial install. With
RISCV_SUBTARGETS="hwprobe mm", the install directory contained
run_mmap.sh, mmap_default and mmap_bottomup. kselftest-list.txt also
listed riscv:hwprobe, riscv:cbo and riscv:which-cpus. Selecting
`./run_kselftest.sh -t riscv:hwprobe` reported "file hwprobe is
missing!" and exited 1. The unpatched tree already listed the missing
binaries when hwprobe came first.

With the patch, KSFT_BUILD_REPORT recorded both of these rows, in order
(tab-separated in the file):

    install  riscv/hwprobe  2
    install  riscv/hwprobe  0

The second row comes from emit_tests, which successfully prints the
names even though the binaries are absent. Could emit_tests limit the
list to installed tests and keep that step's status distinct from the
install result?

Thanks,
Christian

Link: https://lore.kernel.org/r/20261014200115.1363363-6-sashal@kernel.org
