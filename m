Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573216;
	b=zFY0+cT5NNr9NdB0X8tqCYMhMYWGxqSTDSN0sHEbpVgnvciODBTPPbi0PdNSaMEvqCLL
	 Y93/wTaXlqwr7w9cvZu/Ilo/kJpnqImCzb2WFkeqpEEE1aM+qhZ8mmlwAuI+B//4PPVsJ
	 uo8EKfep2S2OcyV2nNgeQbFPRYSgekv0qi8uI010/D9T3+dgvBmTksZkDDUtQIqZCHtp+
	 FOydetLsHvuFcDs2Tl6gp7gJPpvd7AVaxifdcq0pknPMAYWobzVKFQZR9H7SjBebTHPHG
	 rVIT613Qs4FDgebdMAHg1kPvhsbGPxRdDLs00gDGUl3KM3NZU1OnLlzX++gdpRIXlKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
	b=UCA3371sDseFHav+HfR87sc3u1n1CklyVKPFGKuH88uEQRQkp6txKF7UManloTbrQWfF
	 v5skv1jsrNrmIWQ2ll61sUgHJbP8ET23/ZIgV0RFahXNoCLbfwiVePU9YMLr4UcHS49O3
	 +42r/von6nS/WEQYZL4lGyS2jJhpAQ373b83hKr8Z8ptZwo+BIifpd0qqNfuTnzwIVUhe
	 CfveJl4EW5+SipHkx2h8+f6ZFLDA1eq5R8vTQ796OCg/czDA9tzcNhuAZeJJq5B8hVECE
	 ZRMLoCgR5rsAqsRpk87lOCQXV+/gwDMo85MrXZ0hMkmX9GpIxpnb+AxjGFGKp9EjJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P4/BRB0B";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE6A606A32C
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE6A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P4/BRB0B
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f048bc09d7so44975ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 21:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573215; x=1798178015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=P4/BRB0BmUXEhf/mw2fO71D9v+f78NK58ErUJISpVnuLKyMu2oOA0wsl+43tfAk6Bl
         BbNpW/Xsx2iGBIME7DNkvkJn3Zpk8Tv6ZctXUhl2SJT+/K+CPpKe4QB+I/iWACSHmR47
         4zefaWbK0LZjx48Re4Di5VZoO3gb8p8oQHA9bOowIWG2g6zqSIE02gcgU17vu+BvcRYA
         8L+l1Rs5A+FYhRkx2OVS8iDbpv53ma7IQRbjxLnGQKjJw1F9eHUEk1U11+eK/BnQZ1ja
         yagH0letIT4UyKZSLhZoiGTKiT6IOztgNwre0OBw1kKY5WKvxT7mhAdv9Wz8WR4phSkB
         f/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573215; x=1798178015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=jkxxGHTJXPbN8HiGR0VuLTjH4p59b6S/IjivcEHqp2I34rIovVIqpaMStyCV4bP55y
         xWiM63Aa2TFwiY2JShWki1svZ7xVrzjLKSvU5BfS+rsR1usfi5Zj3ZfslJfuC8vB3tG2
         8+D5ruDsMHzL9HKGn10YpxzhwksX+23lMWvScjo3es/LxNHK/3t9DReg83+mrlA6XTC+
         VzUJuAn3AWehpneWNg4RB+G79Aod7fTYJQRtE/AwpgY4d0wKit/eQNifJIPi6lohPP1y
         f8j5wFLye9ebHRG4HU3RbNP8XZUIJQD4IeUVAbrNnwqjsPjsoxNDlTkoAf0mToP3N23w
         KGtQ==
X-Forwarded-Encrypted: i=1; AL+hErEvxUoxhDrOg1+sH1R9OAREqkzaIfODx5eBxIK61mbr5VFQiOMk/kGlvbk2hGo5LCM0OJqGrVGnMmpVkk9C6FA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZDT5fALVow03Xb0bUf+Ge9C91UJSLCzGW70FAY5scTfpV30E
	oLUOY331gfZO2NsMn0zkompbV3Mb+c8BzTcfTM3uIIDDATvxp2S/gBYVYqtLyb/NNg==
X-Gm-Gg: AZFdTZdjC+2GGZVHQNDn9ML+Td9cJDzwnYLLK+OwHbT6hWI1MGWsKWbH6LsWCGJU4Mq
	NK/AtFqJGtgx78kLNorFvy5nfyDrK7QxxlHYqJwmXC198CBzaKlxeMgU3zo6MH295lH4lwOCACo
	tL4f3RiZeky9/mz/PhiYYeHqCctw/EgIL6uU7piB9yhl0bVKeIMYtWkoQeihkTOJGOFrupRR/tD
	wjXZLv8sA2rdMhMoX7MWCnSgxCAOQToHC579Rxvqm5LpoBU04UgoVfFW3VTRcEzZL9ZueYcnuyE
	4McgHugdXh0jaKAblnJKZk/tg0ZFFjtJs0ulXDh219pg7zJWJ23NsMERvm1iVk07EBRHCj9EkSG
	NgvgxosB45GEyxnHMEDD+qUTJ5rMI4ZKTwhj6vuOkfzA5xE3F0/JRg0Z5XSfnDtVVxVTrtol5dh
	oZy+om3MGwUhsHEzwpVx/zkyM0pOPGnRBrbLG9X5nt/k5xXI4OO1wB+V5bPe0/3B5ptZdoRlyTk
	kV9oXYjHTEf5gNYKQBvOF8d4LYjKx7vq0ZaKmPBUNIUcaGLKUbtgpGqLzjoaakzwyxJ2z5BtchR
	DAG8ZPYsjFA26Oxqu0bzHb59kS95lTmMXxrzOl1/rE814+HLXvL3ZVTmNB24PuPI4HrKKsGx78D
	APbjw8W5volwH
X-Received: by 2002:a17:903:b4c:b0:2d5:db38:8010 with SMTP id d9443c01a7336-2f568a30fa7mr1542205ad.15.1797573214734;
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22caada09sm667968b3a.55.2026.12.17.21.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Date: Fri, 18 Dec 2026 05:53:26 +0000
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
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
Message-ID: <ayTKVmUhmP7lIQ-y@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:24PM +0000, David Matlack wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

with -ffreestanding in patch 4

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
