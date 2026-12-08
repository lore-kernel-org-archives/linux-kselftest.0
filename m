Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717721;
	b=30lDIY6rd0cI4+Pz43UMSMxrJCavdIBI6GrsEf6YDYWm78WLY+RVdiYrJRj2PHtF1w4l
	 IU0KnFLGVBR+8Hk0Rh+D4cvO43iULQK/HbTPq44ul59Mfyr7MY8vdZKjzMLtpPPV0UQTK
	 vRAYzn9CotYm5Ps/SvVWs57OZnkHDjft23Y0sy/Dne2fA/XWfqbbBkAO7xsOUmb3NuHVu
	 +RtAO6O8LUTl+QTUE2CVIZlEdHwpkBisKkDC66faBdbxuGLAAiC7Wubifp2XQQ3r50Ue+
	 M3tCvIv9O4FePnD83DTCzRKklgfM/uiWM1iQmAyvBWxQbP0wq6mqnPOkmDqDZ57fRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=MLGlh/779XZnBQy3j74nJ7PaFXil5DJd7moR9eFScE5Tf8EQ/rvD0Or5F422x/aSfUbz
	 2+uTI+h7JnJZ5uuQNxdzNAj3HYBYry1j/ugM4PMvFj5ONm8S/+y9GsfU8ZL9Lyd/Fao2g
	 1SxC8RAHsnTZIDuazZtAz7Ur0t1Lpl7Hf7UbCQVGyjTsYuwatj7CrmUqFq3i3CFCmsu+K
	 oB7+c4B5O2H7H5RNr5d8acupCgoojEa1wFYuXaxNR0okF7C4ab5Y8N+8DrzLnhtL8Z01C
	 8RTlrguHHbjGmodI1fob6i1Ern4rT7nOX+ta+ek9Zjdt7uHRv5DI9nHUzxNVVYDU1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E8F606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796717720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=Te8sdebfkwfLDjEYDMjQpLnL51etJTtcbXYo4ZXO790yMyloN/MqcZpOUIivrruo5r32+0
	jgf3mMed0J370+3uFsU+2hb5Hs+rbzE/W7e1ohk0mrYMc8zlUMxHEx/SaAjJbEIjuXvHG9
	J8IPg+/In/LBfW1j99dkztl5HS7DVYM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-b5Mq6SqfMQKlhOVIIsIClA-1; Tue, 8 Dec 2026 08:15:18 +0000
X-MC-Unique: b5Mq6SqfMQKlhOVIIsIClA-1
X-Mimecast-MFC-AGG-ID: b5Mq6SqfMQKlhOVIIsIClA_1796717717
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ddb61414d9so318265f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 00:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796717717; x=1797322517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=ERCFkFKuM5FDflDuYUpk0oSz/FXigq/5eJ/r4zog0XPPQvP98CXMiMpRiI0XjRNjM4
         ZoEIuX3QrJcUK4I/kDKNqWh30cTQdD3xwS91aGBhv/M7fSR3kXrkd2g0cCkNat7WbzaP
         wxsADwiBuipmOBrmaBjx3iDHBdfKSsJRn1KdQ66MFIfZv3yLKytdJAGlkmg5lHfcq9En
         taW0Jk0GRQp9KFyi6/jfzvPluVKg4oClPdUP9t+KdOPxGnBtrqPbMFzdxtpcikY9HOba
         YSnLmhzKl9yEv5WwUqHfczeAWzbNYDai3A5cTX/BWRcZjZUuOntMM4aDOcxFTImT6qt3
         PC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717717; x=1797322517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=HYL18HJUTmKwrDkgZaqqZ9BptB+g5t/euD3N1jAt3RTTtqG+WBmlqF4KdaXex3FDxe
         wjYbMvLtn7nzflENdOf53yYY7krGOdnfGUB1xKoNTyKCSopgWHf6oOFOK0qj5TFhOxvl
         i3P6Xd5TG2mzP2jkYAEal7wxsYUCwYi/lfda8TwMRU/fLt1/vJrIzKbXCxcDdKXoM7Qp
         veAOtVAFGm6ptR2vVLmDX0ye7hqOZ1bDAzsnjdmNownYPP+rcgd0F3ZGNoY5/pv9UUn/
         qCQGJ+JJCAp4J3yeMdZj4pbKqg/GsrFydqe/vPoDxQkHaffa3z/hTAJY39k0sxEoewEI
         HLCg==
X-Forwarded-Encrypted: i=1; AL+hErH+DFCH/9O8bpMfOYgxRDAaB9hLqL/qOKEHrowgmBbDchfe3BfigebspaAjK03AL823OTMzZnasE8TlxBNVid0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+oDa4SvV8V+SN4eiAbk8hoIF8LPKOn8CirU3EKydS+pF5s4K1
	TWbVQ6Zya4k/kHnHVJytM9XkNdxkEFqvmnVg0SKx6qxJkUbGklP4AnM6vrXptU5HCHUKoGRRY0/
	kG4ve7aNarMwdmqvzLdAbKfIg6SDJ5yo6XsgCld3oI+fw4DM/KtEvlgIwYi/cV8DEL2G0rg==
X-Gm-Gg: AZFdTZcadWrqXqtrTcDZXJvAQFVYzjtzTqG3xKtX0CBURUPnZJLcj8N/DS2PE7Nu963
	8bYW+mjrAicMdcepnMnxUSpY1iqVd8vB/3v2wkkPoInIYVnWy87kI6ZoN+KbKUMqJC7EjjdM7gj
	ceEzwSzVBV9BrlvGyzXvJk9A/MBvbmNuiijUnlK478PJd+xXQW7cklradpfsg2BVyhLIc061fSf
	Vkr4BkA4tos4rjKYjbN8CutcJZG6GxSFYYBtMSwnt7OFtJGx2MwZIimPN0ris3Ui2Wc/UXobafQ
	actGDuHhi0dPiBUJmc073UyWdU0lU+RKiix6IcQeeyldE6BBhcXSQtUdbkXC1R+Ky6KfV1jX7Ne
	s1f59SETVZbWvxl7tSmKdtODWWYJ5pgsjB+/SVSjY+7r1LJI6iEnokAc+6n4MuzoLTiRc/wtSCn
	16mjLAnIleaxvgIr3UpxZnfAcdgh7sPC9YkXgL+aBUvlM=
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189569f8f.17.1796717717009;
        Tue, 08 Dec 2026 00:15:17 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189527f8f.17.1796717716580;
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm30866284f8f.38.2026.12.08.00.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Message-ID: <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>
Date: Tue, 8 Dec 2026 09:15:14 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
To: Marc Kleine-Budde <mkl@pengutronix.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org,
 mailhol@kernel.org, kernel@pengutronix.de, linux-kselftest@vger.kernel.org,
 fmaurer@redhat.com
References: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Marc,

On 12/7/26 20:02, Marc Kleine-Budde wrote:
> this is a pull request of 9 patches for net-next/main.
> 
> This pull request consists of 9 patches by Oleksij Rempel that add
> self tests for the CAN J1939 protocol.
To be sure I'm not misreading this one - keeping up with the
incoming flow is hard.

This obsoletes can-next 2026-12-06 that in turn obsoletes
can-next 2026-12-03, am I correct? Note that you don't need to
resolved any sashiko reported issue: when/where it makes sense
solution could be deferred to follow-up (especially for net-next)

/P

