Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536316;
	b=IuyVdKOdblEjSUiiXZi6OYHLwTLSaSwfxMow5c+RoK/oxWwl5LZ1PxozTkfdZxjlDrlT
	 2uyF0DQ37+BqRbGxa9FZ5sVV44Orvub8pjsGs5WzpKT9YXITAZ8chJXp9ccMLTfzKfzgT
	 9dC+sPsYqkqm4AeamRuX7vzmndahSoNZcc4OapCVAg9QqZd1Nv/qunnfttOS3h8dTIEPs
	 IdBPUGwUh0G99jJLmWWFdqFxA/fLz/ztmNdzF2fm5edWPJB4Ceyruesy2O9Dmr4HrBLqE
	 56HLRKm9YLhsZXPTDzD7szbm0HLailHQyA/i7+43vS7fEfobeqedNsrRxTTwBQ2WAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
	b=amxKysxdz8/Y/GPQHnpSucWpUXLdpHHaOp9F+mVXKdooYE2Tq1uNrkI3u6TOhNPFNlyx
	 QuUzpgGg+QOFOu5dUY3KqstSBVat7TppPNT6z8oU4aSyJAqy/a8vITAQi/iRM9cu0Gkjw
	 xgwBxz5kFv918Hu95m9PBQ5b4bCFm6Ruk6TnQpyBFi+VsoZyLP0jytrObEJ7pdA4TPGor
	 DTHq1jZQlGOP6j/JDhQ5cxO38OlTD6MKuZYTDlYTylBkyjugUuvNglsOnXJicFs5E6w4u
	 PQqiRVwbVFYH5HuNJufLScy6pcfGMosQg//w8iv3esYAB9IPiLvkTSd2ufn26Ywv3sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O39A9e3u;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD88606A339
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD88606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O39A9e3u
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f146d5607aso19215ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536315; x=1798141115; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=O39A9e3ucR5ELqV12s9NzqTWLX1QimCDOAncqPaElKaRK1YBzKc130qLbhydyvbe/v
         DsIu6jonGj9XnX/SPgWsTYcJenNBNSbqxkWaAEQa8Ksmjnw17SrpR54G7FEUFKuM9hG3
         9EZO+b5k55/2TzddXGPrp/Wjj693Rr8iG8he6PTcEdTOrCsnyh2NBQswCExpvUekwYy3
         Oc+gV954K4MIU1P7JZANeVSOS11ZJWrTd+qjqe1Yfaco/lbBal68qryed806AeSowN+U
         RoiTvLYxjGUxaFhGyatVYUligRf8U0cM8j3u+So/1OtXAflRbxo09hgErqCtrDc/Vu5S
         0CHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536315; x=1798141115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=D0FGSOeG4CpKtLNBw9+V0lPmpaNSW4znZ5TpRC/gS5fhDH/A+dtt7xv17VxhZNtIVx
         NM26Sn8hu+Q6XvQuWzcfi5YLnGlAQKWQDTk4npOMUpzDIqRwSruQ1Dzbb0zJU+7IhG8Y
         3Wq0CB1CwDcg4OddttlMW16yDF+lQac6bA9zIS1PfVngSnokadO/Uh5slSB2pglXUp+p
         OPOm4BGzdveHgVcxPYH/QvDRgiDdOMrkO+1URI8MgJRN0v06mcXKz+v028dY0Hq01hVX
         cFQIoP3DBK0AKVHpcpAYyAw6s9BwzuGubsI5aHmUwkhFc16Xb3GBX3BEefw5vS2woOYL
         48Jw==
X-Forwarded-Encrypted: i=1; AL+hErHYNLeu73K7UN7K4+3F/42A77K4plcUtyd5cw0nPxg+M4M08E1AszU09N63Dm0umvU1N7Jw/zhKL1uto/vkCOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEODCn1He7frRhlYA1Yyaj4eUaU3Fyzt/o7eSseAVeDxVCNU/7B
	40ylDlPR6P4vIHuXuVvLAbIuwMdHuM6Wu8EQWD2J1Ad8q5PTOHA4ThrMDGZbGCPmGw==
X-Gm-Gg: AZFdTZdyB2Yk4+u+MlGqv4eHnMlS7JiYZYgcoatH8v6szBgvWxF4ho8kHJdwiaUPmFf
	IXDtNbubFJ5kA8lnJZ/dDe/78W3WtgO6eAQz466gPRqAu2HzIOEaISa09NHEbzXzcKpZfG2g/bS
	/QA2EimqRazyh0XpSr3XsIegyZs/hFetzM2iz6lLE+IGxMpIEnw2urhQLpfPQToLEmNgjBc1DUw
	atarINLP4jFrzQv2/LJoRxG5Z32d8kkZLw393m5cQZ7r6+plUZnj3oPjFerlnr2tXBQLRWgyR6w
	7fyTN/zZod/SeNz/wxu63nv/99iDHIdrHRgujBZjIhPkW7M/0jv/wv4SwMCQcm+V52CCTWQXpFR
	ZktEtm7m8LWZGqBl5iz8ycck+W62pD0udS4U/uglEOFe1M2zs28DyaV8Tf0TwSrlWXCGIzrX2H2
	PpsD3r18oqoEclD9AdW/835jL/nGp/UQUUWuw4Uhr9qB9LqRaiAdDXMMT26SCO9iP1KP5IfGmRT
	h/Qt0E70nnMN1Ag78KkHP/MwgesTJ6mCKPc32TwwpOeD5pANYEJB6PA8Njnlb7UzlGvT9tTH19z
	2P6ARQj3I3w/4SzXE+kN+P5Vdm3K4hyWUXnv6T3yOCxRdFRMFcWAnvTvGlCLnIrBrSXOMvvzuSL
	7G5GMfa46HYU5
X-Received: by 2002:a17:903:2281:b0:2e6:d25:d874 with SMTP id d9443c01a7336-2f568b62de5mr280985ad.10.1797536314335;
        Thu, 17 Dec 2026 11:38:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9173964b3a.22.2026.12.17.11.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:33 -0800 (PST)
Date: Thu, 17 Dec 2026 19:38:25 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
Message-ID: <ayQ6Mf7kDU0aYPCF@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:23PM +0000, David Matlack wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> Build with -fno-stack-protector in this mode, since nolibc does not set
> up the thread pointer that the stack protector reads its canary from.
> With compilers that enable the stack protector by default, e.g. on
> Ubuntu, the binaries would otherwise crash.
> 
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..98982cd236a4 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +# nolibc does not set up the thread pointer that the stack protector
> +# reads its canary from.
> +CFLAGS += -fno-stack-protector
> +endif

With LLVM=1, building $(OUTPUT)/init fails to link because clang optimizes
fprintf(stderr, "INIT: ...\n") calls into external calls to fwrite(),
which nolibc defines as static:

  init.c:(.text+0x640): undefined reference to `fwrite'
  make: *** [../lib.mk:230: .../init] Error 1

Since patch 5 switches vmtest.sh from calling "$CROSS_COMPILE"gcc directly
to calling make, this breaks running vmtest.sh / run-vmtests.sh with
LLVM=1 in the environment.

IIUC, adding -ffreestanding to the NOLIBC CFLAGS (similar to 
tools/testing/selftests/vDSO/Makefile) fixes it on x86_64, arm64 &
riscv64, while keeping GCC builds clean.

With that fixed (and the init rule / init.d changes already planned for v3):

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
