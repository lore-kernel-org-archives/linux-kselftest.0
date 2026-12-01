Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142766;
	b=ZGty/AlV6ZNVwlUhQFWne704hMK0b9YhfxtOKytc0EsOm7uvYGIsJyDk6lsElNWRCaFS
	 9oWNSjo2b0Qxx30Lry+qTfv0znGJxs9cKAygv+XcPdxVRD04WmpgjEg4iukjF0EgMiXap
	 sJnl9OrHHEpvthZo5W6zOeoH1gR5QvYoSCsZSGddlRBvECoG7YyNv4oFtKooidWAVkegk
	 PWtKsHLu687dvgVvBtlGrJi70AJN156Ebg5kUzYHID4/0Gk1zvSNMtK3ycq0yhvEyaDys
	 7Cd/GskfgS2k3SD6qgkIqXXIwsaSLsLbrGRxNJEkU4wcL0BR3a0rH5ZLHElYda2+d/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
	b=WKq84jmVinu8axyyYsbX7wgFPEY6EGw/k0wgAukeBOpqIHN+1JQEFseNWrbv6M+M9F7/
	 kwh8Kq+v8LnqMZ1q5aOlxIiwPKsE0QUf8mvV0VQniOn6zBqRZuMzZvEuBHT4akLRlr0xF
	 TxSKtqfn1xqUbCeOKU1B9rAyuZClykuH8IpxNNNK/tZvzhm2qsdwmSfmdSxTybIkodb1J
	 UqD5Grx/VGtDj0gxxNOGCmSVbLEklQcaC89gXHLbySby0haaHZBqbS4txJyFI+qvB7Iq6
	 nyrj+N4jvh35EC/j9jJzX8vFT7YDoDkZY5fp/iROvaVzulVMC6064a/kuWQxN+wX3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtHTbdQq;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C632606A325
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C632606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtHTbdQq
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5430f70c827so139696551cf.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142765; x=1796747565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=DtHTbdQqCDKXpX6vRiiS67IJtaI/cZGkw2uYuEUp+8/W8FkU3FbgWwlpSSDMzhvcRZ
         OqwdxkJPJtx88SDjknaUHQtyAJUFdWC7zejEwfm1n4PKG5KR6PNZP2mVFMP7NceQetOL
         qi++4UushTDZEYhcsxv32xTsTOyimA/bIChAcD2iBgkBtFodzDmK97eb0SZsKPDT4OSA
         YY5KmrGhCIjlN/L4JzVVQeXn2hDe97+28ud/LnWFX4aVX5I6R8uDdj8A2gpVjMDyr0s8
         2mlwbj58kamCMjEjg1OD40ZpZuxMN3kkt3aKLy5EJ/tuQOc1+9u1Nou34gvo+QgB1k9n
         5PUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142765; x=1796747565;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=VQCQHS/rXK0LyGQaV1WCOE6Xt6jyEfBLtX9v9u7LMqQ9NrMXjuo/OJKcyNyNPAwbMX
         aYMrKSmYuyHp5VdDX50RsA/yEG/qKBuAJPzTKRyPA1R+ukzgjrY7sKYgBbGOPfTeZB3c
         xHrQdXJVA3EQ0qYzefgNq+OC9Ey+c/To9M9+lGURodSf8hEPl9nK2uAEZtwWxnPik+kO
         x/XcRcCGeLdV1R6NX0qEmBDUJjaTIeC2K52rQjSTTnSDTA5CMAv7twFLq8eMjn+dE/yH
         dcIvIILitJVMq04md2Xfk0rPZP0KHl2zZZIFE/NG5iEF32AwxhY3AbeLP2fifwHXT6hy
         9xrQ==
X-Forwarded-Encrypted: i=1; AL+hErEHcSGrFOKsd79zLuKDOQsZsrqP0gDF3qCU3lo1+JwwQNF/zRp7E1U6xi6mEfVePdlF/eFyOqwJCdjUmLdH7F8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PQkIRm70aemt1PslXQHsdlCOHAbTZFUB8u7DlWKIccKAvRA41
	ZaH9RPMTpDMxG94yteSu6WADsHEOMsnskkOB3VyqviPrK/cxfMmft1lS
X-Gm-Gg: AZFdTZcGKMWa3kPEEJgNqVgki+aIcoV5ekUWkGxx80ptJHgGzMNoeBJzlcTssxKuy1e
	RLPC3HQdrwmalep6ibC6HMMCsScPi7cDNYpDun6YeNcipyFf4Q3WnOCrxUvDMRs7X2O9Y5WR1h7
	GjAmLfMXGLxZbadAghQkluTw5aepem7qmn8P8O4hp3nGp4yASRRAwOKmao/5K2FgGLT8UbkFf1A
	5xWZ4KMzFyNFvcpgSH7CVVceUlk6pb1Hosf9nT297UUUn3E008LkTKx3m5cGZV/89NXwlo1EfU/
	+uliD2SEyVWThByK6BNE48ote/NWTMZTWQpQv9lWt2EOacd3k2QkfIKYm1P1GwkF/7LfZKtbNhL
	zWmtsmFOBABJ6J+2Jo9Y+jeLBR6JpZwKt+ICxVAKHGf/UHKTQvh9gFbCIxwqgf75cMw0OwEa/2M
	1tq8Bwix0K5pqc2a33D4sd7wSkoIt8IHJpMBn4tofSq8U9ic1DYkMT82lCm3etunfEhLJQptiCV
	ZjiSxtTYYMVdiDYy5XmOH7A+MVpk7+91vXOq+FgqPYJhqfQAyGPt+4xADmH+oAq5LBLRoO8U04c
	6mc54SOGRji+pU/Ug4InwtWJPzpKmQbp9lCe+E6rk4rf+DAP2yh84RQGKQHj8XZ/fKACIzH6F49
	0J8Yv6Q==
X-Received: by 2002:a05:622a:5984:b0:555:e775:5d84 with SMTP id d75a77b69052e-55d76a3c660mr735627911cf.44.1796142765111;
        Tue, 01 Dec 2026 08:32:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882ea2dsm313920881cf.15.2026.12.01.08.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:32:44 -0800 (PST)
Date: Tue, 01 Dec 2026 19:32:42 +0300
Message-ID: <d702930d5b486dd1b8a7ec4de135e62b.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
 <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Sorry about that - v4 went out before your comments on v3 reached me, and
the result is exactly the mess you describe; please ignore v4.

On v3 you asked under which circumstances the inconclusive branch is taken:
only if mmap(), open() or lseek() fail, or if write() returns anything other
than 1 or -EIO, which cannot happen on a freshly mapped anonymous page.
I'll drop that branch and reduce the comment and the commit message to the
minimum.

I'll send a single v5 with "FOLL_FORCE write not available" and wait for
review before touching the series again.
