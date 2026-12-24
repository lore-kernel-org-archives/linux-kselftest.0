Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090654;
	b=AVYPmuY+7te0sfYIr+PsgJV1BTLsr8yhOWm/guPTARcSZgt3GZQpfIp2OxGSPf5CB7gW
	 KpogN07MkAxY/fd4px7znVTrus50CpOW7vpkLysZ1aSZHenFqlbWK7s3Nf/CWM93pQPnx
	 qkIlrDlUfwawW/wwnzqgNgdOS6eWsKbPqbJ+Wx9PBdNwoydMmF+fO9Qw5DhIlhq2q+smw
	 4Abm90TnQsl+Mv2gWdSEliuA6tMZAY6za8wiWLYIA0tKqa0lwfl84mDuBXQFjVnLXQTLs
	 nSxQ7NAsE/sbnF4/ntvzZyjdpylDtQwp3fsz4NSMoD9SVFUnKv9FI866HfZWDWrQMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
	b=VdJiKGm2PCms8m3vUiu45h/yljZJD+HeoAZtkkONtLvF6LzphG7lc75xxWnQoies/G0m
	 CHD2b/eV2eihWkmG3EwGEmOnANk1T1CO4qqYPdvm7mujAcNbsP0g3kRAtPvoo6skcgPAN
	 r+Eq5k2IAqKoTqe24ykniAnblaYnaBbwwUAUgDZ7YAMoyWDtoKKgwQ4zRiBVj6JlbKrzk
	 jB6w26z/cSIQDPwbXU1j3XVzC/kmKgZNPV7GmCoQVHp6Pl46rnM4lgOAgCdiCiepdxC5Q
	 PA8JGMsfisenKlQzBUwTIhGKOeGs83GD2IGqeYO07kxWUxUc9Ax9gANNsWvfSlMtTdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NfluIpJ2;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEC2606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 05:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=NfluIpJ2
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so22166105e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 21:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798090652; x=1798695452; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=NfluIpJ2qN6ZI+gkmzW0QLVJk2t4evfVGrp1C8YJSuUE/fV74BBxSdMuajmzqsFLVt
         jZeXRrjracf9jw5roUO9qzR6MDtMfv9N3Z6upqZPPXg5+0puzsxiEOXZfp/h4UBvKpx1
         F24OGTJBsWPnOkCrFme7IzCNBkk1JJPZJS5AOuDnAXNZdhohZtf7DnMyO1NHaZDDNph6
         56PPsqLrQa9MNLKyV3914bAtU48T/tTTvidyyP4wXOM7xMNKIOJZjxvt1WPiWq/nILu7
         yDG0/I+TrbzECU32sXw+0bKQCpc+aYlcemtvlhGaD1fe3AHiaephkoPcqMoXpLKlgvIv
         wnuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090652; x=1798695452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=TDdfvu0NIX4w3VwZmeC21HtJd00YIbW1ky8KkM7bNyFfaOwcJcp1ACL/LzuXC1mun9
         MMQD5vY5lJP+HoYWQlY5helSdvSmJClOQft9gpe4vzJuBc/TP9hoIOs+GuL6zgWyJOxM
         AzZ+KI3SU22dIlZAkrUZuhK3hYf5kyj36wZKgRLahZZdOcQZDyNpkhde1Z6oVqgp140t
         +mvK+2Dfx3JrQYcI3CtXHvchj1guUmWolhAtDgnbM/LbV2vcJq6oWeKzqYDBlh2lpony
         u4PHAOkiiKCSmTThywSpHO1Mb5dQahCL5kNdH8Z2xTYVMR8uZmi9nTqTo9LRjzxo+T/M
         5+hw==
X-Forwarded-Encrypted: i=1; AL+hErH7a5RMQDWSoMhyjdB48bT0QhN0VdjIAf942Q1a5fasM1g/UGntGpfu25cAYfnPVt1asKqyS6FcG7XXWBCob+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFhHEalo7PCboS41M7Ies+xGrPnkIyFFZR47lQmOi4EhiDOEB
	2LFHk72jmvVl4DcmIbeRIWyCB+iM/BvGfKV64ctrH+j+YODXsTXa/NCXA5lldLIWL+U=
X-Gm-Gg: AZFdTZfJJ38VcyUIi4cLRr8unZuXoCS4+G5TxDDn3AqK0ytoejq5/yNxLmhNAnnRmgJ
	QUpWyUlzUXEOBIURKhfggZyjLGRXqDVpWNpdBBVeA/K5+1R6kFzehjJY+d/S9kgZqpxxfsPmEvS
	3GSJ0mXq6s7md485fsMXsIO3j4c5orh2g5onXwL4kIzXD1s8o5U19CSwmZnybNwZ+X9X0LKNN+Z
	L1NZ2pUdmtVCzJV34OEYFxm8OnXCsL28LE7BnnohzTz/mRTIfcIpYCgWdDiUuf8ayJpos9jTHcA
	BSTtk3umJOWo3F08eqFY8dK8J4We7y8ya3TzOPtrUJO8tZ72tpOyWTDAcpkLmkr91id7VWgsKkq
	To5mcPI4wpTLl59kqstTwcbY12x4d57BhnPZivucVYmDAyAkK1LQkyFhJGnf2y9jYYLTj5DL/Yj
	1jrpx8KL4r7PxKBRc9DHyqBYgVcO4KXI2l+1yfdcQjFIpyDvdt5Z8bhYQLowq5AlD2Rjgza8yUb
	F1md3mt3/RhDgeY32BiAThN61YpEip9fMmphenoihhW1wRitaIjr9ILiW4ZwQZbM/fzeWby1zfK
	f7psu5qI1WZ98DsSXUOY97Y/Ggzv8Vu5sPD3N+hc
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr87729785e9.7.1798090651206;
        Wed, 23 Dec 2026 21:37:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm374397735e9.4.2026.12.23.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:37:30 -0800 (PST)
Date: Thu, 24 Dec 2026 08:37:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Oliver Upton <oupton@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <ayyvl59iZePA1A_I@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <aywpGSfJYpr282mA@kernel.org>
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
In-Reply-To: <aywpGSfJYpr282mA@kernel.org>

On Wed, Dec 23, 2026 at 12:03:37PM -0800, Oliver Upton wrote:
> On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> > These are minor bugs that affect vgic initialization.  They come
> > from our formal analysis at Pereq.  I don't think any of them have any
> > effect on real life, but they're hopefully easy to review.
> 
> Besides the sashiko bug and my changelog nitpick this all looks good to
> me, care to respin?
> 

Yep, I'll respin.  But I'm out of office until Jan 11.

regards,
dan carpenter

