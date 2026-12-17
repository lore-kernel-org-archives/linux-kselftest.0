Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535592;
	b=R1tPlqlH/TAGfbpNV2xMhu687uFRZWKX4KHTY++rF8ppaJ8h8uwFSRm/3V/bx1HNmbSy
	 nKLuqMKrnFbplNMsEpaabgwznTPgBxJmPI6cGB9kv/v31lVivykX8g+rEzzKWH3hulE9Q
	 1/EIlabozx3+ZWLb+t7+O5g3veX79uIkNqCQYYVB4SbZPeOfu/qeK1XPYAvefo7lb04I7
	 xaFVcvkF56bIXMmQgJ+xoQl5P2YlGYveGKzktCgV/TI2VSlUp/EOPK/EzS/vqMCtE2Yxa
	 GTr+hmNOM/+oVEgScpzCaWMdbavc+b4m8YnWChXvAUDBMi65+yuMO7HA92CeWJoLnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
	b=MCCgrKuRPYFJRdDYKq+IXcLZ4QTOMOaODIxRvze0ZVP2DFnoFStmtrNHsjeSkTuziV+K
	 Y1xbnzw0r71WdcITYG8+f5mg56eMAovXeuuaDtprlKRpyvgt776OzQMoNzTpvZCbd4p1E
	 DypbPDKh9yX8Z1y+yrXHtJH3zn2zyuHXdP1vz0wE6Yk7eLqWtgADkLtD7KYwvgXHAtijJ
	 hz7uHnxPMbXYxLjhnELMfNlEIPck3Wg+quK3PvE5Qr/Ua+uRV/xas6VIUp38thHnY1z4D
	 w9pVRtX7p+gz8hP+IZi1/MWC9+P2QnwM0mOJD1s0KIdvN+MS6WeMAoXa7igELysP44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F75A606A6A9
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F75A606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f146d5607aso18405ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535592; x=1798140392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=HYuVGCnl9mSEppMwZ8WsnJ1KftqRRl9wc9tQHA07M3LjVOTEC/hDSZdpYNkkZtimUq
         cArKUvM3c+3YEcer+skK1JU46sDw32cXeW3KZri77reXD6TulVWB5V1yQ0KplboZCpFW
         +QIF1hOKraDc3UIwd+kLAdYnZxf1khBLaS/jWb1PKvg8fIo/jWq3rORwbxZlPuQT5Ps4
         pQ9Mqi5A/ZS05DyQ2HqHRn3aarvu5NktAMghCCe+xmrzs9ldM15MqPLpu1hI7lLx3WQz
         g+LyM7027eFfolvkcls7Koe4xi1oMMmasYmg+czwChmECjPoJp5HJsLAvD8H6hXWrzWp
         eHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535592; x=1798140392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=zcmQqTRbBf2/L7G7qWe81wGuCDq705FuCmYqix37hFtYVlkQwwgADbHU9cYU1oyh9F
         WR5TccPAfbXr7k4lULb8uFQ8z9Krii++L8gIjb6mXC133Is9bQvgrPVw3UpfT22o123d
         f4pnh4G1FQPbMT+QaUEugwx9TxnMGEe7IreMtet4KSiLFXgQ2TMJRzEXcxiGuqIxwAQr
         aFPoOBwSpCEWmi7bN9LftQr/3P64FJr/62O80Xb5oC1NpAAo3O93+22zNTl5anJPdC6M
         a0M7d3o1Delc3Dzw+9g1K7IQRYTuFb2eHAv11r+a6hSdwtWUEJOSigQp7lHupAol/vAn
         qS7Q==
X-Forwarded-Encrypted: i=1; AL+hErGrEjjRYuP8tPN6NSgGiBu70XFHvTwIKMEBLzq0WQuN4bi8USZg9G5kv1qyrm7Mrl6tI7+i9a/9HZL687PqQ8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZPwRGMGv0uk/tzNiwAsi205Y2fOuNvgl3smoLJIBvY598oJyd
	ZZTkE7AUg+nqwBNRNx27c6RPB+8IuAsS2K0kU75LlS3WRgFiQ8n6VVmMwT7MgSuETg==
X-Gm-Gg: AZFdTZdS5yrRET/s68F4RSj9qUGEZhShQ/b9q16M1DqAM+rkDqbjpEOmS9PJrE2Vp3X
	JsCSnPNU5Ht76bzwOr7QIk9LCDGIEperL4Rwhalq1zwSQypBM5Fvi9pRG0eBR7cqR3wHh4+SG0G
	ZBOO14XWc3296o1DTAt+GgRTvApN1aO2r8l1cPbssEUa05CkycKkoKtyNUmvLCOmlw65/39qkzc
	M4Sp6upKZHTVUBDsam8IpIe4Q8owy7tIEIUEjgoelDU8Eo9Ha32y42aTLvE6zdJua40RNUG1hBk
	q70rbLM+grbkL/yMjLHRe0YF7BLhuEz+mCtmjMWvc6dukHNPKbqeU/Z4ukWmO7dr01cRmuLvkrG
	DxODtIrurfJNdgwbYeCauUPuwdi7hqnXk8ptpUlwZFCdErI3tPPkYwVuZWFByEGn0HJQTYkJObn
	/Yk3XYp/g+F/cxpKZWt6cJ/SdZWznswbO/j3g/vwkwa8fHr+gYP3PWOIESGtib45Gi7POlhB1+h
	0umCTh/vqy0HE9TxqqcsK89SOTAciWDzT1fQKhSUsmKu3yJEjEZEzIeRIMu+aHNZU533+QKqlFy
	HFisBdyAjY8R/WK0rqhCdVrXxeGp9xZ0BzzopNadGci6POh6UVg04LRxUoYFyDW2S7TJeBtFAOx
	NfjZhIjnJT56JMA==
X-Received: by 2002:a17:903:32c5:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56723de63mr523525ad.18.1797535591389;
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17413905a91.5.2026.12.17.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Date: Thu, 17 Dec 2026 19:26:22 +0000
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
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
Message-ID: <ayQ3XpRDQaapCKli@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:22PM +0000, David Matlack wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
