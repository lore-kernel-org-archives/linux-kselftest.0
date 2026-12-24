Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089047;
	b=e5nLmee+P2uyjAp8OZPrnPf7hmK0WWhgytoHjA3VsHHWVy7fmewrEGnD0+Vc/IxS8yOg
	 0KTbOvPok2s7CbxdNLziryeOngicCW21ni0p6urivEyB+fQp2/a+J0c/mBL8H7yjxab2V
	 Ry5PKLhb1BFttQnwKkyfIJ9qwJlwWoPEUi8OqEQHhv8PPq0ze8PrvdCUGBz9slBK1zbxn
	 PhYcCYqpi3Jws+Gh0TbdSve6RnQk0YUbi0NU2EhTtpMbTHUFhyt+EKkjMDhB8RQSPD4wt
	 +l4RGT4y3uzm/dAhIJxtu1J0C0jt/R2nqzd3saCSt9aGT+DRgfsCDWuM+HVJ9d5l5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
	b=n2j7ZYg2yiRIyEnHZgmaKIc4g3IE7XSwAfXEAdf1mH/G+fVYXQg+OXFgTpAVaT27eiF2
	 AK/FoPAN0zcn1k+8aJU9HIBcGHTgBrm4VzgKpqbaRJWolaQlf2prz8/FZHSQuvmuGiRIG
	 4y1pK+2XHSi/gYHekxOCc8s2aOIHM17BnSRYwe9ddrHr1NGotM3ef82e/hbAj0oLDSwas
	 pYt7BeVwtFWBTlJF/Lg8J18407ZIb/7tM6BZkmLd7yPrBsXyxBWgmyQ9EQ1PfISd2opZc
	 VBHGxenaX2vCV+7XNqdGNYAu6BOFFUVllZ1neDGOGNwJSMke8d3UusYZqGDJtrgKUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B79606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 05:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JArtgKFk
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f75a56b914so180355ad.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 21:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798089046; x=1798693846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=JArtgKFk0FS3eb/VbyXH2wr8zgn7oEqyJTBrF6mW7Bb369bFdXTUfOvMFZcBKSUM6Q
         F0I9VWh6Z2mNOTyA02Dpv5tWvb+bDP3CmRu5bJp3gaVYj4yBp9F561FK8Epplx+z78L/
         maLUjDzPhZhkYt+/6kDIV7ORqpx1viPY6zQ3DwUkMAPsPGJqH+w8Cyyc50rtRveqOQ72
         +S9XIfeVsQEK5iJ+FmQs9gfTVKzgYJLntWhWPqqu0k8IeXJVgdm8Gdu9S+c7xsD2YYGr
         2xUjXoDzlK2ta1/Cp//5s3k2sBWBcTxUTqAuC/HWD88WUsOqxgdB5pG9h+UbiZ1BU37s
         bR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089046; x=1798693846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUzuRdBJ7P3T5RNTh+4TmQNCgYtlsJChQIW7QX9yVGE=;
        b=115mhS8OqO/HDeKJa+DGxVByvKAzVnJrriwCXx269tSyP/unTZU6tFLgr/RO9WUa66
         GWU1HHQ1ijIPyBL6/LY7Eeeicny/mKFM9uRi+PmKDdWIzggpcnl7MncPk8foOROteU7Y
         5jQtMjjmTim5/Unx5KTBvi3KOP7z+Cj3D3P3e2GM/ZQtIPCePewa/Buwk5HxKGJ3hYHl
         SNpv7h+/GGHrLLLhypnwweU2gGyzVHCakxtbgRO7N7ylDq5plFlG/vY8xSSnXg8jG306
         o34hCoOgRIXcHRfvqBgtQuDBwibOh0+WBzqD6wi7eCI8VLBHfEQYLbhWKLQqyXEc9LWR
         Bi6g==
X-Forwarded-Encrypted: i=1; AL+hErEnRGG9b0IokeoR3w8bOn6g21PZjmtch44HeoGUlq8sYpiiQgAtwuR7cK0SjeOw6o361hO6jXUJuPvZZa2ZIlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGslEoYASqh/3D2G2yyyUCT3RbSz/D3TKhxcz8cHhSH7ngLK1Go
	xdXLgOM6dQSmxbvqdIsQMZy3sPeiCRMerrWqav91vdOu44cWRNpj03ZddRbhaJrFXQ==
X-Gm-Gg: AZFdTZd3MxdzNAI9cPvE0A+3P5XhzaAI0aDFk3o+WXmGHMCNDicoUCmgC1i5gsvwXf4
	QS5N8q5Ic4QGjZMFIkQSglegCCG3A8laiDfX/kQ3wBQ1ywBx85fKSkkzC90wH40mjdqfAZIsMvA
	hTwhb+kmZLk0rNh9v4f1NeXe8K/HDdTdTVMfxYV9WiweNThrj8fxW2zoPWb5yXcPB7rrU8C4OU4
	gdjZv+DKq+0PvtvDEMBmCyGJFYIfQcaW0M/45U2IE+DPeZe989aIH701QtAmqTYYjDczfWZBO6P
	V58/iGCcDrvNRsVwKBLatqjBJvSYC0eALRFJpLb4qMcqZ/k7n9xXdY30jyxMMoBKvvVsb5mL5YC
	MUiaMb6YCQ4bGlkrooxC8MD7oymlYjKNMe+wou08o+sH5++jzPAf25Ogv2ujAk1YoaCqMg8gtQ+
	2oZwMGyofbL6Fi549sJyYj/WZUdM/x6+qj0q6nPVem7ozPwjA6agdqZ4v8HMSwGGdeqeGvFT5xJ
	k0dqKAkxFzr3vjCzBSi9WAB79kt/XKHJvSkrpijU44A/dk/6jPsJO5ZiHlKmZ/IuMe/lqnlY3UJ
	RG6eMTtQynJgxArAKbhGUGqMokIT1Fe8u5T1n/1dRvJ9vjzde/4Jyu2XhGgXNnH/ecNGkhY4AkX
	SifuG2zPuc0Suju0YP3Mqga1btNMoIIA=
X-Received: by 2002:a17:903:3504:b0:2f7:6729:f4a9 with SMTP id d9443c01a7336-2f767eecc0emr6533505ad.10.1798089045645;
        Wed, 23 Dec 2026 21:10:45 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm103573775ad.46.2026.12.23.21.10.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:10:44 -0800 (PST)
Date: Wed, 23 Dec 2026 21:10:41 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 4/4] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261224051033.GA2545543.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-5-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-5-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:59 +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").

Can you also say what the bug was? Without commit f920bde87fe6 ("vfio/pci:
pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()") the write never
completes, because the task keeps taking the same page fault, and this test
fails by timeout. That will help anyone who sees the timeout later.

> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Please also mention that one run covers only one mapping size. The test
only accesses offset 0, so on x86 a BAR of 1G or more exercises the PUD path
and a smaller one the PMD path.

> +static void zap_bar_mappings(struct vfio_pci_device *device)
> +{
> +	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
> +	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
> +}

It isn't obvious that toggling PCI_COMMAND_MEMORY zaps the BAR mappings. Can
you add a comment, e.g.:

/* Disabling memory decode zaps the BAR mappings, so the next access faults. */

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
Tested-by: Vipin Sharma <vipinsh@google.com>
