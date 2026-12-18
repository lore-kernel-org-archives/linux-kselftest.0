Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576686;
	b=fp5nfcYX7Ss39Rvp2oMDtS74KjNoam+2c/nGsZqJufs0N1BUP1SLv0/cBO1bTNw+yg8R
	 0/t6W1VmMfH2jq6depXwtN5N4WQY49JGRGTdtXrZtGRa2flKaDiqsdIfR+jZWrw0w66Ry
	 ivFyDFcBzrkWj75JnKH7Mq0llkU4YZgLBvaFXblkb1glxqeKQePDvJBrcVdHMc+axXBDZ
	 MpqyasLE7bhOSQacvGTzFf86gMsv9elAWW+d8/c2SVIrEi6uesjgv7mXwyXtdeYGfB9ht
	 4nwXKEA+knn2E8W86m5QZcW4Yh8IZV3N/TI3Xnr/wEGGHOOZuja8xANXUSMOSq+qWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
	b=xGMi7jDQ2Weu17vO7+ELsmbWTCuLCmeLob95u1Srbk1RFiu6RNnZB4YmBl8cfHV+8c2+
	 CdbaWgJZnzFZE7pVVaQLOy2BWdU2Zuxf+ilmZc6DFn8b1xQBdDZQTmZgVabR3oP42Cbkj
	 bLNcrtCfN13I1KFu2AGdvZzniUpfU66zkB0LJx9f3AkieIEXXcdQbwkQYaf4sVuYvTOJG
	 woaNvGlRv6UgBadSWxBiRF8YvxpReMXEiCFbAnjm2RwQl6ZcbGZUPqcviNffJdlhloF5a
	 Rc6H25uT99tivtfg0Y6sXqi91walH+fIhi5y6Bd2XydZolVICMUy1LOsGTFdKm7xGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="F/rUw0pT";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE12E606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE12E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F/rUw0pT
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f146d5607aso49175ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576685; x=1798181485; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=F/rUw0pTJ1zHbPqBn8sSpfNKMqTFjYfv+Qdypab4W8bCWyecO8Yfz9WEtlyvIWuukh
         I+OnIO4XrQc92+TfeYjduyl7ohJKbzrVX4AnkCBmEqGCFUrI7p7lyy7qy820AH3oo+I3
         AUuZge+0hhG2RvrMM/0yrIdUpZ6CtqySuD1H6vreOH4Zdf1IJ31jg1G0622Qv8vM4uC4
         kPJgCmHvvtUXfBNcPSAf2vF9D0fKz3YDag84ha/D8iFwkjpLOsP3lWK1AUsRmftmktXa
         VGKpuBk/gcYAxi7g0WrEiQzH68WMevAgvAdTQgn5ifXSGqpgA/cwVNEmFrwUa3/+Tx9p
         jKVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576685; x=1798181485;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=w0nFt/pQBJYukS3+n5EpuZkKbUyA0ucSflGi7ZdVeatlgzQUTa6yLr4cTBhkj+rNNh
         kCa+nWRB2bsl/VhVL5QdJIc4bSZ45F9z2xLX0ULEW3Vwvgon/Is6LltsgHwH+6YnuMmn
         hGM4ihSEeh8HqLn+xZeQTLwrjK/na1y36kxpae8DxJZ3x39MacxkfPf21u2Ft/mGGhR1
         kCdHRMjA+m4fIWg+wfI+yahs1jYWUzPnZjuu2atY1rdpyeVucqEP1daUckAuE2TXhSL8
         KlwmnTLQY9s4gDlTtsbdySz14u5dWPcHIHgst/fPsoomf7JoHzFrgpuoMz2vF0fpAgHV
         hedA==
X-Forwarded-Encrypted: i=1; AL+hErF8eKbK0i/BMkUAlpgRef+XAOQlfwFKmzpMFbfBnI+t0GoDRWjOSxi2ZphJxnTC1XDSNqujgcqyN9zT84+kIRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGItfcG8jEB0N4Hh0DLvg8gnBBX3Bc5iUYsWJbZV7sX4Zm3QfD7
	d0/iKkZe/eg5F30xk4rKL5vi+l3nseR8Cv+5TRBm3s6UhP7cS4Vw2ze7KzZbQQT6WA==
X-Gm-Gg: AZFdTZesrbcyjyd+pdSCPORunCRhqHlMWLCLVWkPBZ69cIvk0Kbqcd/t8LGs64OGudR
	yGxikeKQ3jERFDFJq3rgVxA1mdoSlZjAtHChk6rJkCadWMqeUkM3xL+sbCdie4hGZUJrX/e9UG7
	g6ElyoWmf58yaOPCdO/4dGx1mJW78wqPkvW/zYX4nVL6R9oes0/rsYcWTUb6iC/k2tIqdtwZ0wf
	PxmYr8YabZHwKb5W+QjfVRHcCm6xEthXTKyJ1NR0g2YrsrDhc/jOEeTC9g3RtN64xKVJ5ul6ynd
	qLaMbkCjLRhSAVPwghLtFz8dCtSszP9A8mwDt92z3AA2vGuo+1V4+E/HZCtkhS5Xvenep6GOErC
	wSvcyVAmfjexAH3dzTQbd5h85La0xITl0qSMOShlOoeEzsWtv+HDhiJrY8Qzr4ADHZ/kmFhK0C/
	vxa04a/Et4SwgJbVjAUUc+Nk2xj2/R2VdlYKTCTQGlFtjUHzQGXkEHaHD9BtojNq3zolZN4GIXA
	GV4K7yOhBYpxyOAY6Cl6vFJ1N+C2LwmzWyVoJMgtKEZtgSRQvZIEVPpVGsAe/gqxEYh18x2N0A7
	JZHyIRSZ90tRhHSJX6SMd2TogWT07xUYdGWTOs52K0/FgueVtVLJTRvVHkiYQisNsPjdVnImNgS
	38FN4ruppozRy
X-Received: by 2002:a17:903:1a4d:b0:2f5:4ba0:7faa with SMTP id d9443c01a7336-2f56d05263emr899325ad.31.1797576684308;
        Thu, 17 Dec 2026 22:51:24 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm88948045ad.12.2026.12.17.22.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:51:23 -0800 (PST)
Date: Fri, 18 Dec 2026 06:51:15 +0000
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
Subject: Re: [PATCH v2 08/18] selftests/liveupdate: Support a different
 command line for each kernel
Message-ID: <ayTX4x36NN84tyFw@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-9-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-9-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:27PM +0000, David Matlack wrote:
> Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
> definitions, which are only passed to the first and the kexec'd kernel
> respectively.
> 
> When either is set, vmtest.sh writes the kexec'd kernel's full command
> line to /cmdline_stage2 in the first kernel's initrd, and init uses it
> instead of the current command line. This lets tests check how the next
> kernel handles preserved state that was set up under a different
> configuration.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
>  tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
>  2 files changed, 46 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index bcb401295801..45abf45c206c 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -21,6 +21,7 @@
>  #define TEST_BINARY "/test_binary"
>  #define TEST_ARGS "/test_args"
>  #define MAX_TEST_ARGS 32
> +#define CMDLINE_STAGE2 "/cmdline_stage2"
>  
>  static int mount_filesystems(void)
>  {
> @@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
>  		       cmdline, flags);
>  }
>  
> -static int kexec_load(void)
> +/*
> + * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
> + * reuse the current command line otherwise.
> + */
> +static int read_cmdline_stage2(char *cmdline, size_t size)
>  {
> -	char cmdline[COMMAND_LINE_SIZE];
> -	int kernel_fd, initrd_fd, err;
>  	ssize_t len;
>  	int fd;
>  
> -	fd = open("/proc/cmdline", O_RDONLY);
> -	if (fd < 0) {
> -		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
> -
> +	fd = open(CMDLINE_STAGE2, O_RDONLY);
> +	if (fd < 0)
> +		fd = open("/proc/cmdline", O_RDONLY);
> +	if (fd < 0)
>  		return -1;
> -	}
>  
> -	len = read(fd, cmdline, sizeof(cmdline) - 1);
> +	len = read(fd, cmdline, size - 1);

Should we only fall back to /proc/cmdline when errno == ENOENT?
Otherwise a real open() failure on CMDLINE_STAGE2 silently boots 
stage 2 with stage 1's command line instead of failing?

Also, to match the truncation fix planned for read_test_args(), let's 
fail if the command line (plus " luo_stage=2") doesn't fit in the buffer
instead of silently truncating it via read()/strncat().

With those addressed:

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
