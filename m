Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409330;
	b=CgJZYMb30DaQ0FYuJX90UzAJ9lIUzMywr93DCHt0y3TZVU4h8xsdRdgUGFf82G2/KFDo
	 yitFdVQfrg+sgAdP7exC0vYXBcg3aBaxF2Wg3/wzXQLPXT2EeUOw5Kb19T9KA/LR1YbsV
	 xi1b1kIUYNYnt4OBDynzUlmQ82MSFUXl1Lzkyh6Klu4WKVxclUVME87A5EayBMGBdx0Tg
	 1a8+mmK4bFAe2QbPXZIOOijMrwtfazDRh6VwdHOTB2E1tVWkdR/QtmGamGZsYjKqoSxKI
	 XeSgA8VFWDVGi16XOUQ+YcOo7d6BGSjW6E+Z/lTBl8GNso7+8KIC8OeiPHjDkGqxS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409330;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=Lgcy7oGNfjz9t+ITr0kFg1ivtDOV3hh03LlZNXOMuv2j2SFmtSHr51O8+h68cP7ZtIYu
	 etqcze/zQ9RBgWp8WXP+UGGrpEd/SP50vuKStAUeuYzOjL7lX4Z+zytBYYWbnwRH62brm
	 oD4pziKHMlD+F/OhFKTlLmJoFZm1DYvZYBw8ho9km4/VPhjd/DShQNGsHjVvy+/4K2KDI
	 H8UGgNh+kOfDYng793tODkT50aoDFQZcF7c64ALcpNdB+d5NrzlP0he5vEDoN+tCKV5vX
	 siLjIXlCPzFeh5x25fWPVmtGIsTJEqnO3MbEv7WPEQWcv3nBOYfZ2BBLXKy3/TVDZSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CWldui;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F995OcQw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF14B606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF14B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CWldui;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F995OcQw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=F6CWlduiMOdO20urm9rp5GFIM/l3EpzSIyOlg6ybiYBDb+LIVv9+NVgY5sBKemVkhhPdxS
	f1jFq7C2V2/jI6a46FQGGE5vjZRQA9TSmahZExjUraeA/AJifDQQ/tszKQOZ7PsAFSOK1t
	qyhfsrY2okKk997GhjLHbvtwRB0hjZk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-aIyZMimpPj-E1lyHIPe_kA-1; Wed, 16 Dec 2026 08:22:05 +0000
X-MC-Unique: aIyZMimpPj-E1lyHIPe_kA-1
X-Mimecast-MFC-AGG-ID: aIyZMimpPj-E1lyHIPe_kA_1797409324
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so11310245e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409324; x=1798014124; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
        b=F995OcQwjkOoTU2uDrJVXi8MUU4xWU6vxYxSD+futsR8VNgDJX7GDtrKh0PuRGquED
         W+9LdrOj3NJRYxg1OcuBBhu45WxAlhXwpVd5JBJK4nj+Y9y7ncUKvXXpY6h2dY90nNso
         Na5Rziaf1HtkUaabBQQihFgvDu9wCg7afq0FBGZwIooLTOFrmJCPIQ2T/EKQO6Ym7xiH
         RjWzWjL+/VR+wNYs8lOY+9OsQ3YtJr9TZouBl6eS3PSJ1IWRAVjt4VXzqiF/t65wGIfs
         +4znElJHlS8sgOXT5vVis0gGConOx+gL1s10pf4qRQ3ANKpjhYoHur7MtYJJP6puNfuK
         Eskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409324; x=1798014124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
        b=HCk5poWV1D0v+9aGM5FCldpF0GqyBpZLeBg65h/RMk7qsoCdiVbgOD4fmHqxPGGue0
         PkHu60fB/3U8xMNA6bghNWNqKDTrJmblT4qE5rQLO2j+4GEfqsQkEptEv2SHomPaB+Fy
         YwZ+jBG7nFtPoWrpMfseLfT4yYfs8zFuyBOgy50CuNHtVIQlb1qfisJZzvybLklYKyGE
         axTPtXAn42YVZGE2M1uih21ubjmsrYCZAW5bU3KGqHvbZPsjdA8kzIy/1uWVZqXO5Vhp
         73WdCVqV5+buyugAajPRt9qbGqk3ErRL3LKD75bsdGZ0aXlD+FyOzFwM5SCElrPw+8d+
         xJFw==
X-Forwarded-Encrypted: i=1; AL+hErGdVaL4exXBzKxGPL3RJWgUTdYwXgaH1bLTbYGYgFlrQHQa8r8Z0lgulV5RL6T9bsYoyqobr5XD20uDdH4zbtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIfdAInMzR4ZRGSG+DrZfayjweAtZ371dAm1pW7uI+s+lIqZ7s
	NJJDXZxwzDxTcgvMj0y2SLiaS8eazxhiXNZR5v9NKOMQFdlmG/GT7QI3low6Y8pnhfZHHLVdWZe
	tXjoU7ug0FLMVfz35aecXe6RiJyBvS9uONrhXpwIfurHDCPeDZvbQc79wUI6pwXOukDtvtw==
X-Gm-Gg: AZFdTZczLT1ixB0vKyuXU+iN60lknRngqM1BhXjEz6H058HHMQVNScT7kVuVrR6N7pX
	+Vmu1OeX8TsLgjCcfUOEXmd+vkBzgoiKdGxpacJqvpxUFc3XtgCdmzw25k/pyB9d8xptVgkODRT
	1I8sIVfkgXKCh7xNZGOd8V1Yvn5lwxjB3a7lBbKQnRIsdEM/4yQp4C0myrb63mZPcZwhzTqWIkh
	WOtORzQSvBYLPLOazJMCnczp74DCD2twgI46+K4UZ6kYSbcOXqfCeYDBwc+klWgyL7SptmITLxn
	HO2d6h6KY6PBniWxrW/uMtKPebqqlNJbP8ck8mIuxUBvAWQrrBr2HxVwiyH5wjBchWF+c6Sevg2
	MygoO30pG3Thn/vaOBtpuem9SSfXg8f1Ok2JcWD875Brmo2l56teWb4khMemt
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149785e9.27.1797409324558;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149315e9.27.1797409324084;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm20312375e9.1.2026.12.16.00.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:02 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
Message-ID: <ayJKHp77tMfTiF3q@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:49PM +0100, Michal Luczaj wrote:
>Run socat with a caller-supplied socket type rather than the default
>SOCK_STREAM.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
> 1 file changed, 18 insertions(+), 3 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

