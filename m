Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576738;
	b=ZIUozvE6QTBtJfHSqD3gMdwRAwadRtzH6jy6UQwPFOjwmzzzi2Ou5O1LDXFutoHA0bhq
	 Pnm+KpjSd1cXst4WqQsk9iKRIDovJMPqIJkqo96hGb04GhZNkurhjKgMs1yUDssnK6XOf
	 NQVma3qESPSSuHU/3t4YNgsR7uWjPfvfIX/LFbsmA+mSDzl5TQjL67qc/tZaR7QW+MGqX
	 pVu0+qP4KpSF3imhbTVyhz8l3nzP1BPJ1lkFEoxEDt27dYtPMSa0YLhA9slCyFfkd4RZx
	 +W88ZOorPaVu4TKlBrqGnlnwNY1wTWDlqf39IuKrP5hV6zSEBlgff/XDkGM7KBTyEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
	b=fnP6zOO8JaF2VtLcLflltzzwC1J/FZqJEbNeZ5Cnmf00UAsne3758isRpdciYF9SIxBN
	 08aveOTR7iU90C+rgZVrWkzFMbbYKAw+lrg/a9ShHeDdvo01jJldVxvH/B52rC8MOHOuC
	 7hwj/LPto8gH23P9Sp36ZmY6UcDkY6403Iwkg9BEwlneRVIFVfGW1Xjkcd9dLgGRSQZG1
	 4ISqfUGZHNRQKAhi+L79lCZX7gQHQR5lQaekl1fI7D6TEBKNHb/eu2Le3NvxRUxjWQUiV
	 Y86a/lqy9nOg3zd9Tv+EO+P+dHLe0ihNCa30iov0jY2dnbCXfw3nojusQt3q+XVPhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDCD606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDCD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so39265ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576737; x=1798181537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=cJbxXmNZoqBySpSKE1VzEv/Gr+i1c5zkYxhx206/AHhS2VFykc15JSdNjcnpwJivyk
         cAXHMjbCKNh0HVhKRkMm9qhjjLQr9rr8/kQRxkxVqdyEh++yTjPDwWCKzOrlhcrw97CL
         kNeU52XQIERaFT7+F/BCP0USS472qAuBJLNRKajBCf9qIiWkDYM9Gy5fMKWEJ/6zYBUY
         sXur3tcFooP2aHh1j6OlrhUL2YFrTJdlMZ85vH02zoGnt1DhdGjiHG7lyHoKjv9Pww9k
         n6Cw5xU6fkhEe36YozN6GJnz7DH1s9G7P5b/Mdq6lTfLafYgjMmdCfS4LkOApkb3Bor8
         YKvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576737; x=1798181537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=LdsgEXegpC23jot5/fNhokZIohT840qvMRUJwTHMo8sjlbZju1T1XdlOFMu9VoqeCO
         YaKx/O+e2Tq/0intGGNMi90y8WY+jvvFI8HFgvAoQHFnc4W1pykhTPHKHcKP1sp5KIZg
         eGOeAcr2U6MSuDxcP1HS20etR9MFwhORTUNstlzLuvqQcRSR/z6h+xFvA8ZRK0Vo22Uc
         EKVY1up3orrYf67SESzo8VGDsUkh9o5Drv9puN4TVaWnerD75P/kPgxI2Eq+PmI6UmOn
         +JxKHCCtYJJYiLuDJJK6HcHYVmLYV3Kzv+m7N/ur7qwe21ZSBGlxX+mQFrmprbf6kV2u
         6ymg==
X-Forwarded-Encrypted: i=1; AL+hErHVQwf1V+Gye+oA0zbofbDUeSY24W5a6ap/ZsHGin3E5yckZaYVgL5FsZCfHJ+XzSYo5I/ssSSF9jsOnxAZZR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7EjDsBhsBZysqvwkIxkR1BbxI/nE0D1jYWYz87FAwnveBcNUM
	01OHxZXTX+4Zfl9/cmR8pq0JHS/EFkq/h1OzYc1CryyZLRSEwjTa0cNPy1FNN8azfA==
X-Gm-Gg: AZFdTZfJ6BRpf4QRpl+v6ba5E93n6idPuTtoahFtKjwPyQnoTPfgoceH/gwKvGyphDR
	hH2UNMloIRRilIc+IE1+XGI1qRWKb3RTaYioFbulWG35O2iIT6tPDOclS+O+zXZDcs5RfvWvSdg
	dP9miCeEWvd95W9MWtvVF4a5pZDqzEpd/Fv226B0nA5d5UR0PPR3E/NopeCGO8o6SL5Hh/vFTzv
	QleF4eVcecjxdKyVm0zx+plDDqczsz7ZEc5cPct2bD593Yb9kDSEa7joCFtkvC0BHaTvpLIgZnd
	EobEuUFmNUfWDGYkjFMqoJaHSNjoK7999wrmBEtqxI6/W3FhzpmIBTXpH+hesRVrDfbPbpSTl0r
	dDclrkM1/2gsfFR2j7TaARQlfH01FsfZvw/vKtj5mtnIXTkZEe9d9kKlMmlwCmgc7rGuvxxIf6d
	d6KbwW3nqFTRtUuf1TTXj1Z6RYaQzc66cZbgA/4J3n9BOBZmzeV7Zvy3VFsMeDgxji5+fj0XdDg
	HyrRl63/1V5ehN9imKWFGOHBzFfgybWoZ2zF1xYGc183knTi/qbPrtInV3kiOk9F3CeOyW7LcI9
	ACFbAqVxEAVlHKUEl2BPjhdoHizxYTjmbmAd7j5j8gnuaJ4tkJ1nG+nV6JrBAUEp5oUUGqMCNHf
	zdUl4yEL8HAkb
X-Received: by 2002:a17:903:196b:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f56d023e1emr891455ad.28.1797576736918;
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm90527455ad.66.2026.12.17.22.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:07 +0000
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
Subject: Re: [PATCH v2 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
Message-ID: <ayTYF9vwUoVnH6BV@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-10-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-10-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:28PM +0000, David Matlack wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
