Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409357;
	b=oKu0FmUquDDrkUQmXKi715aIjo3hSaiDKPIXxoYCbmHid/WUrbiEJohQUYj8odER7hzp
	 VvKDzbCtKDKvKbg3we9EriLdVsOriMIUCyXiXNY+E55cLOTcc3VT4XK3UY15GBKlZKk+U
	 485lQtpzTdbxrmPSuGYSMPZLjExazMCZ2ZgH77YqmwzQ5cRlpa6/gEGvEFwBadRsZ/nRX
	 UZYIsIo6h5QEMWDqUzpPPb3DqadY0xj1Oa7dH1M8/PznX8/UvROSnkUwHiIqUjNdGPWjL
	 tCETRMPUgXKoVKNi9Y4qMK9aiTI5M5Vr2P4uVl6cCJbFZoN2D10tprw4KnYAZEg8QrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409357;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=ex15j5fwjc76yVymzJcdcuG0glxBZHk4pepzv/el0O9JyTacclFl2MdniVdoTXxH0/Is
	 xsVwUuaEw3nxEhMSwxmLbB3WUcPjYoOaBlgaMNTDyD0hZdEGhjnJW26h8fznCswdD0XqD
	 KaIfEmHKh8eGPHi4XYFFW6051QkgLZN0LXeFKXioM/qYMdBpzAi3vEP6TNTAwwwPaAwni
	 nFfNrqbMj6Qfh+7xLignGZ5KMMnur+It8QnGmiAxp3lFXJHvO3O2PFnD+Ymd6RMuNebtv
	 qBDazTM/co5sfGJCzjbXvLt9jeUowX3YPdTYybQZivQy8MI3bHQ2Njp8ZfssyN1BfdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sPZvIc++;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB46606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB46606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sPZvIc++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=LWao3i8i0bQmkmIS58GinpToEKKqZKtrdhRvLA2yZvb32Pk0AvTnNhKOmqNQXDe/ggyOGX
	vf4HPNDdroiQy6VHvGijTRiVeCFSefNuWnsb72Bn1zMNMnDj9L9sp6J3nq9RBaa7ztDZmZ
	Vm2SM9stmslQTPXakN3ahzbvjCs85YI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-548-4SbEDi5zOoWP7E4GDyRXcQ-1; Wed, 16 Dec 2026 08:22:34 +0000
X-MC-Unique: 4SbEDi5zOoWP7E4GDyRXcQ-1
X-Mimecast-MFC-AGG-ID: 4SbEDi5zOoWP7E4GDyRXcQ_1797409353
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4db89ee9994so972629f8f.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409353; x=1798014153; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
        b=sPZvIc++Q3jrszDL3s4N+FaMFNpEC/Rt2deUBvsRkyryO6rR6ilWm5ajZNNZLsheXT
         6qUCrEM1a+K2Vg23pPrGiS8NuK5RpCqWkDWDwxpnAzgoczEGR2IVUInUrDadUl1yzHff
         8I2+xbqboLHZErdo6YVcQ0Yuc2ExmjNTLnL9WNnJHmJgf1Fv66yKOlI5NHIV2aPfSnG+
         ZizxBnV+sgNJ3EPCNSNzLj+1sxcj5eOOiuXeV4eA5o54vnc2kG1jduF+fGsCEcVoxJLa
         TrKIgeP24jQVgxlJoFwtiWAigu7rECI6E7eKCLb2ccgMkjLJ0MTRRqEVgF55Ut6vYGK9
         PJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409353; x=1798014153;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
        b=bHq76CWfXYHMeCyFHPHkNI+/86JnvOAS02Qqd9E4xu4Mj/VNmpCfRGq1I2PZPEtAE/
         lZ4hJ5S6eLiYEMyLD3YK4v/s7XuOjoguqw3gZPS8Kj92W0GQrN50wUhXowJS0ZkQnHKx
         pVl6EntaiUmiipLQuDb/6lOgsrJI2+A0n/1cKPhFEhNIPwlD1ftjkOqNCinuvGSukR9r
         oepkstGBJq218mz0b0jdsXh/bsXNU0ugS2C8xJH6M34ZViuUgJIoHPFgItRqKTAvxyMi
         Do/EPVDDd/fLEEN+aCqfJwTLCDciKUOGRO2Pd7FSiDL0Z8Rhw8tRKBLLhjaUshtibFsd
         1NMA==
X-Forwarded-Encrypted: i=1; AL+hErFTF7OCBbFZIyIhfazQD7HcwQ5+oL9ymwl844Sosu3gmhgQz0nf3w3jOVPP6J+3blcKJDtxo2qiqtMZuT+XROY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKwgFWr0s+3WTkSO2DFo5s0msPFgx/3OdRlg0xmV31PWA85wZ5
	dlK8hLIrArwcsOZLC67tZ8zZxIGr89fCdHep0pT2f3/gOpcdOXKIdE8BcRYIB1GELNQVhoCZpqV
	hLgRt0qHxWiCBRXT3O5jeyyinIkXXQmmpKLE4mAU72EAEHIHZxsXJMsh9WwttA8LsXYoAIg==
X-Gm-Gg: AZFdTZdWnIyH7rU+KyGdZ97sE/VcMHhuYG49504qyRzOFx+fWfLXc8XJNcNWB25mJss
	q7CLn9PQ0HqOeKCgD9Eqc8gLDLDQc+D4AZYTuzra6YlAmVgJqLjIGKCa1njt6vxuwSIjW5ceH2f
	7dTte2j/IIrpyn5ZcxXv0mL/Lv7tcCX005L2190QqIR1N8D4TEOvTgegmUcDt2Rd2B7V0gVW3bt
	IefHlVQyzBu7G65lrN0fmBiP3f2UirmB6JcY1Gj4dDK1Bgil1PgLeYsZd//ByQ9tmnqeYAvnq0/
	Fp03BmZI57LY4Zmx8Ev3qehNzFLJKb+uFtskX61JX9eBOQg+HajExPBSIQ66/QRQWU7ovW+IIKx
	4xRbxE9b5n0ClJJi2eQveHAdHj5uK/UFm/N9Vz4RrggJjAYdmMmZOY2coKM7Y
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197361f8f.13.1797409352929;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197321f8f.13.1797409352455;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm3766434f8f.48.2026.12.16.00.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:22:28 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 3/4] selftests/vsock: simplify loopback tests
Message-ID: <ayJKO-AKoXdWlqgl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:50PM +0100, Michal Luczaj wrote:
>Let __test_loopback_two_netns() take the expected test result so the
>passing and failing cases can share the logic. Fold in init_namespaces().
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
> 1 file changed, 13 insertions(+), 35 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

