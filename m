Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899621;
	b=DyvInkd2Jdlai+uuEBQeZLc27AkGO9zjb46JhoowKXUnXLRQoVeHi0nBrZcD/J2UAstZ
	 nIEsozs25SS5oRxMjS65YSlbprQNJIduNvuj5pWwm3TcAAuAzpbulMT0QeWO9XtsVzaMw
	 YzaoQxL6VFBCkELMJnpTzV++oGkuReHuLjvf7mkj6Nwe61HJu8DLC0dVMf3rt25Xmf+kq
	 sPgInOMTg6aV3qEyj31YacEk4SkL26f7u6Iz6gpH3ANaEAuE497ShM+qc0V9xU+nD/8qS
	 HrWjt038iEWgAiGI9dAadGkH1I2iZqgk5xkrCx5duoi9HlkdtX3p+d+liR4lt8ERq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
	b=ErB3F1mzcjlg8htU7I5K1JZm3ZDFB1UGCmoHc1PZS8yf9AUZXKSQrKh3ns4nPNu/ZS2A
	 FxPSWNITd7x6QTOuGdcTA2G+LM8zXXY4uyT3DmDeA5kwKd/7uP2g1XOypMKUWypXI1QIA
	 yDnPz4IMrnh0S+d1ZpdaLRVXboUa2u34M5C8kXxDDbvmEU7NtLnWkrJmHxFBx7L2spJZ8
	 mr1AfVDK3pHmwzeHhroAk2g+HWINntmSxSjJhs1HpRLma2mXFDRdCIesiidqixxIB2ND3
	 J4HSot5vVSc1F5VMSIGtvuVrszxhG1CyZi5A4IhCuCwZlhmHUKngwf/sqk7rR08mJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98543606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98543606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso772236a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899620; x=1797504420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=d0omahgNTlKmhAhtT7/FaiuKnAlspgVPd98zD/RAU4f4MxBvf9M5wHYylwNM6QGFua
         NptQU4t3AawJCGXKFaPQKkix0JLixVcs9WQsmfKehpST87SHvdpccnhMZGsUSZlja3Ks
         5gBedyc7t8N6lZZqHDMjdD4VXC6iDXwInEH88X3y2Fr4F34evDrxchmYW17fVmIrCvZu
         OmzRb/Eus/8LuyAgGEyZKboLjkxdM1gIWPdVES8yLc3dS6zGAgEwipJpQ3vGFsBgrCv8
         AbzU8eXxBdJ9pntcw0YfzBEa03BCy1FUmAm7iGFDG3ZVyJ88zJHW7Xxk1exhagoWIh4V
         igew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899620; x=1797504420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=uY069PQIS4N5cnxAgL83LQlrLsqTpeEodWlNeJsqQhNopfIaPcd7ZA8jI3wT7U+26L
         MiFMSOiTJH1+ToD21BkrgSMo7FNh/KbRgecLahXvY3a9iwdKg7lXvUcVVZ6E9vYsS2Ce
         31iCUCDDN7GALP7BMdac9g9aPnqCNCDl3kQYEhNnAs6l8d1hfjtbyGQTnRV9zGdu/PV9
         Z/MK3XqOFpYYLJhXqHJNwVWhI2l/yoXgDI7WIClKrZx61Fd7lKFXuNOHDj37pOhwGL6y
         ZKyZROodbuBFyyW4xma2HYG7DmSAv4rhARlmNSX/tUcjvhXkJErWLSd52tqB32J2KLzA
         9euQ==
X-Forwarded-Encrypted: i=1; AL+hErGOR+2q9ChC/UicxvGAqI8LmTPFZxc5yt+xP3LgwGhZgQyAD570iToqQk2gFF16a++8l/5/bF5YwvusCzBTIzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAP7xOLKQJ9IKhglurGra6K1Kyyk06a50jMjg12yNJR+EZ6//P
	x2vWJVqYan/cUwPeH3b5R3W9PU/eTY3FIRufytl57YXXqHBgDM2ebJbf
X-Gm-Gg: AZFdTZeFwcJ0XkNgx0jiJQ3wbFrAk+O2TJgyXVrYRI0/jIv/nrE8wkkGz0TPp+jJuNV
	aWdA8K8FDu45+qs7qZHORV0AdW9KF6MK0nKs6eEP5pTkuoXcre3uKJ8jnwpSA3Tv/j+8xqPcsLn
	SrUZqSUaJoxKvZp0qORIbHoaY0ZyfA8fjgDtiCaXxM7DcSwL9l0yNKBIUN0ZNUaEYJOqNxlNsM7
	1thAa70vonEHuajDNpPfhRyrx3RUK+vPh7N/Nk1aOt6KsmWk4XgcocouoZLT+DdgXdkr1wX3L0Y
	OKPHMAuf9aOMz3tL0hUZULaw1auxaY7oGhvhWn37oQknaowdDnP6u/q5MWhvjhZVRvyH1sWzkHT
	u2AGt1oO4yTVxkNPMthh7Fa3mTylKWLNissDFmuqIbPBEZO1nLjrgKt+zvVjiOMHXQ3E2u7Lp5K
	7nCyaMAp8x0L9icVbOhu0u0ni2+UlOwd3DgEXA9ilGzgvTTHKfMxo1UkKb5Wjdwi6fjJ+v232D8
	5Vx20t4Ej0o+1YhtV8TelfJJ+IGK48/TLF5GrYvRoBWiQVNpWVRxNwkK4vG4C6T+6qpUN5l0q9O
	O42r+yJFM/pVU5BHsaiRnLeIc9asVrLzL0Jy0soUGhetG047Ciw7fhPXKGYHx4yvCpYeK6G/Fj9
	B+Ss6slk7SVSDyl0a
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b86f596ff6mr5094674a91.19.1796899620027;
        Thu, 10 Dec 2026 02:47:00 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a055f9casm2932479a91.14.2026.12.10.02.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:59 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: David Crawshaw <david@exe.dev>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 18:46:20 +0800
Message-ID: <20261210104620.2316004-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I ran v2 on v7.4-rc6 in QEMU (TCG, 2 CPUs) on x86_64 (q35) and ARM32
(ast2600-evb, Cortex-A7), with the same kernel config as for v1.

Passes out of 50 runs of write_extend_eof_test (v2 version) per kernel,
"base" being v7.4-rc6 without the series:

                                       x86_64          ARM32
                                       base   v2       base   v2
  extend_beside_writeback              0      50       0      50
  extend_beside_writeback_multipage    50     50       50     50
  each of the five older cases         50     50       50     50

None of these 200 runs hung. On the v1 kernel (not in the table),
extend_beside_writeback_multipage is terminated by the harness
timeout on both architectures (one run each) while the other cases
pass, so the new case does catch the v1 deadlock.

The big_writes reproducer from my v1 reply (two dirty pages, EOF in
page 1, sync_file_range() against pwrite() past EOF) now runs 5 of 5
runs of 15 s to the end on v2 on both architectures (about 10,400
writes per run on x86_64, 4,600 on ARM32); v1 hung there.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU

--
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
