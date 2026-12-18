Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573268;
	b=OUQXQFZ0P8hqPYvUKmIviXhgjLv9o7lvourbjDvx9KvBwFXZV2Mv060a0ce/hJSsWi2L
	 q1/2+eyKlGK+S7oDkGggCZkdAmKyoJFbUcjLN1krrWxccI5biqg7hDFxPAP1wKt0ozdMS
	 NJX1Xa29sWVL3d9J1C5KC5hEVVHdAugQmT69GFcVbYfuZ4maDt7XCuETHV2QgZIu7GbpW
	 o9CJhxSeIzvSV3I2r2z99oJekumJBjQTbidUa2WTnRAsQAL0eT7o5opqwes/OfqCMvFvz
	 LcN1377gHivnOECF9DmgkgeJ3+0p5BMdfR1pVIfEE3HuaUWOaNCjGK7UPw65awN6cwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
	b=XQU3/PjJ7zuRdT2RMFEXi1zI6SF6bfsxgCXh/gtET6/CYrXySpVtrtX5Ichgdd9iQyAE
	 KML5HRO3ex8oQrDP2MXyidO0T/E07c74Px3MULPSQdFjR0QAmZE7JMf8941gE8cTOOpic
	 8xIQqTg3bq8TaeRi8fznGA0dZBU8UuzHraYMCLnPO3XXTbtigqnCt3khYbS97fqLMe+Pf
	 NYjBJJ20MOpi4PLrOTKDQ+eWhk/r5MEWiVQJYb0T8EfdwbuZU24fTXf0jn9uaqS9jkTc5
	 FHNBCog2+4ckJz2h4Wd1g7jodxLII53mFF+6oBq2Zr3+BfFOJfVhLAuriSPQ5wJi9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D78606A336
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D78606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f048bc09d7so45095ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 21:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573267; x=1798178067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=HEQvlZtoo7m1BneqNdmHs7D4QJMjGXQno+nBTEVID8DSwmDyJ1Nr91sQRSc3gqGNxm
         oc6a1wRQtX/sMzcGM3hZW2e5Epqj7jh0cXvDn8r2bzXpbj3Ap39SalM5/zcrgSJOkzqC
         RTIw9s/4PmxOMJ+kQhHhcLpcpBt2C11zCfYOqvQEEbJkwBR5FAEgiYLxwqzqmiA8UE/8
         bx2JyFQYA7vW3eo1xwpAPx9YwKv7RVgEno/PcdVk0oZ1f6LyGjK2MgzmZv0AsGzWXk7z
         iDep6lqsF7BYj8hSE2xJZSLWPku+Zl1XbtwrwGU1zmnT/6u4MuEKB2x/iA9MJtS1eVRT
         QxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573267; x=1798178067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=UxztfOKYrU3Ds9ZTlRfayp6DuMyyxZrgqebKqiiMnCoUymapL7JOIWVdQ1/yDoOa7V
         oFqAz90kWWl0TL/tbyDu+G0dMW8CfJrr4w247f0qCJthRUzWnbzYv3f0bYj01cWqR6Qd
         S1HUWiCqjCLFlFybexR4//q3jyeGcEsZisDfCVUbyvTfwu+l5V2IaDmxG49STLGK09V1
         NATQF6WP0Jx9yxeFtOenPVMlDerZhirB4vgNmZyrjtO9wrTcBfDn7oDCOehzC1XN4Jdt
         t4N+rjSySPocOb0EUAATZMqfSCLu2sw/vxtMRRfRjep/KZI0wqFdnOlpLxcClaAWSi2P
         /W0Q==
X-Forwarded-Encrypted: i=1; AL+hErHzdBAfTO2KScGKzTatxZg2LYBjWaI4nC6g4TwL1qNPRWvofHsGN2Q3N08fxeNUEF/2fDpEHU/GVh0qA8cPZDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjE8Mbervno+T4wSBynLxdHM8rY8RZkcgd7MmnE4RvnjRKZONN
	6yeCxdJsz3VOvNshHuZlgh5tG+V75ktWqHgVUiTLunbG61mA3jqBgGFomYajE5sx0Q==
X-Gm-Gg: AZFdTZfJvavoza7at7FCtFcHtQrud5aYSNsPx1vzNH129Cxf0nHUweIXlJ1YnDUVbJh
	f+Z1rRtG7MOs2htsR8DSLDi5ZQz2e6ZQ+z/eHeelcdgnaqgTm0ZuRYeE9mVqGCQ1aGIFZlOwMwT
	E3JUzk6HUy34eXAQyGHqNvQHUiGutec6O5Mb92M3CPJs8865fk6gHw7YmsYDWULKxL/JG563LvM
	Xg1E3Cw8eupIocd2eCdpuEhaVgmC5Z54LOIe16q3D+FAkVTCVo6CsfQzth5rULRe4QBIrFniGi0
	dehw8HuFcHDHPxpRjE0qrsuQgH00TDxo/Os5WyRRhm0HOoIqXywCozd8zBnf2WuOAmEZfhB/wgj
	OcUxbtzDUIt7PGuMXc576Yv/kr7rekPUy7JwcSxSNrcgmW02KaJO6/ZryO+Wkg9zku4LSFA93Df
	I/DAbmAE0+uR+ztt4CMO8lUtgsljOKM5JGHxfy/FnGHZ8NGL3zi6UELHUTLEDfsH1jMUfFCKaE2
	nrqz+dtyYAqjQQZNPXEb2XeOc/xnGJzu9nP6iPmN2PFwzViocmrkr/Nb35t7hwVWcNu1yaDsedV
	JtZrhE21GhRXJAYkM0OnSdu56kxDD7HeLS01YR3gxpfTsHcKVv6zL93OtYh7vgP8OCGvPs9nEdl
	cF6I1/5nvO2W7
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr1980525ad.13.1797573266831;
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm90515155ad.9.2026.12.17.21.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Date: Fri, 18 Dec 2026 05:54:18 +0000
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
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Message-ID: <ayTKiqFnLVqoKygA@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:25PM +0000, David Matlack wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> This lets tests that need more than the default VM, e.g. a specific PCI
> topology, keep their setup out of vmtest.sh. Test definitions can also
> live in subdirectories, e.g. "vmtest.sh -T pci/root_port".
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
