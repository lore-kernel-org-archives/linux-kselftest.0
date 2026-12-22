Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960505;
	b=0wWEnTKKVWmxGQQsNYb8CiSt3NSdBHNeuuXUxQVyNZ+bWGF2wYqIddJgJ9O7x3zVZNy5
	 XAR+mrMdxa3sss45joNMq2C4jLD65SgKdOJ467ieu9xiMZ88XluT8pNaFsW0LfjE9nnD8
	 KKWm9cgaZ2C7YXdLJtee6Vf0QZCuGp/Fccr9AFgQbheflr3N1ZCuJeuirQo/MKUczyb54
	 xLQdSNQi2Ol4x1Ygra4J4zVvmtU469xKRLYhpR9vtZqX7Nb4YRBgcDHJzJAnh2W9oTxiw
	 ELDrgd5IUkrMZupdKJ42lP4g8ScecsDAaxgjwc0g2CdP9Qj1XHWszZ3hQUZpNAfTRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
	b=CqlVTf6Ik4OTsjxjvb9aT1JlGvJfVNumhNQfnM/SnMee47l5skxKKF4in0REDnQi4So3
	 tSq6DMZw3Saqh8pHLX+sgvY72zZgHvnzNeheSBretSlSx/hUP4wndlZSAV7Wj4zIS6WrC
	 n5gtbkBiDO4Tf4x/Y+F2kaD7SOCR+5uw6V4u63oqpwKzM05ROgkuPg5G9IQp56QgY/Hue
	 hyIsaieRTKS7AR6leR9NvaFKY7Dlbf8HMP8qX29Bg2uY1AC9pKtnXHzqLwrL1Du87TWC0
	 UQkga1eH+AK5HNW6V/2BP/0RUdJiR05tnDjktVVu/NQuyra40MrWD6nliiiZYcOLZyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F5D606A33A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F5D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWKUwi3C
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso7786395e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960503; x=1798565303; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=gWKUwi3CAUypvQWzvyMJ97tan3UNUcIBr5FU4IhcFndKJue/gwvxRtzs/j1km1XA43
         y7UcKsIuYSXEbvwQinZTS2aC2sgzSEzEP/EvaSHd1nkDwcVES4cV5Iv+b/54zEM8Jr7o
         wBGyI1rvzyyjGZKiY6TA+IHNIEEhAESaYi5cJW9xTbLLZsQea2uB/fA6fCiT660QI0zF
         VDjUnn7ftyGiANi46dWz3yrvB4fspdR1YTZy44BguQAJCkGsYOUz9CD88Gp9WxiRDQfv
         JTzOmg4SQWxguSobC5IEskagN1ZBXEZxOb2vvU5BIghPTQYIRddDVKCW8Y+9KHI2oCkO
         ZiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960503; x=1798565303;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZR3G3w+MNTb6IqhB22O2lhgHErcxWIxlDa1AWBX27E=;
        b=Xn8dpXEi8bcW3YwW7UndYJak6dreNZJSGAjXGjW8b+TV73pmFyVGF9PV7RNiz1m2IW
         iaA542d729JnjkS2V4x++ZkJZ5Vpx9EYYBQmQvBWBSKQsFgueF+kYoxDjjTCA3k182Xr
         Gg4oj8T0THv/kTVhi1HSile6a/x5XQsg24X4CwxrdSl03LM0iEmTGGSeRMIbnJUWcfAw
         bodRsyNtNjgHaa+25eew+RfZyDL0bYaswI5ANJT1in9Az/WFyoZDg3GbA5hpFSPzmE95
         2swfyKsdolFiODaj2xEBK7sQD6yruCsbt3MLDuXZe0c4XNa+GV6yNkEikYif3ryUhOH5
         /PTg==
X-Forwarded-Encrypted: i=1; AL+hErEVel3M7XnuhZW0zi3KgcVJo45FnaP/c2B0IA2PQJ5hGc/h+V2kNBpqkwsn87yf1uhEwNNQBz4soZUxRQH2pDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsO9LlAh09lvPN0GHDdYoXM2eSP2Nu92ywgI5e/wlDrx4NlIz3
	52OOqG/HQzYxsR0L+IwrdX+MS7ytIHhmGzV3x0OLjKnNkCIgbEocRV81
X-Gm-Gg: AZFdTZdgbCNqO6iXT8gS5B+jOLCYFW5wsvFNGVnN2zniLz09O+TRj6jnWz0um3OXGyO
	Rtew7OWOMfKPYIk18FSVV6eO3n2m5SLtGike1J/OVU9FSkRtIkarWIEaCN3Gbprizoani9onc+G
	GHilIZ9wMvzRi4cgaayy7vSG0YalrnPIQHgmHZECZAwiCBloq2h2zfgKe5IXoQe4g2ZF2gH+g9p
	GTm2iOCT6cHNhoZzfH268zxA3ksqItKjKd7ektyOZxLWivYx3ErTcdrR5pB+Cmr5swS+tcYPKez
	FV8AeK5XIPVKfQ84fAk0XnmxYk+QNCCuSISwmXLKdHAUyR9oRspawBqIncwMt0tHIsSqCo3ilL2
	6G2rP8CD4GchKxUwpDNPkfgnIkBnNFS8FSkNMfUynWL1Q0BpUbRywx+E0O5LxHg7MYoCSR9YYMX
	PNyvTPZYyg6lxT/AM70LE5MxSamW1wBHZ4IjRlx2cbogH7Ne891FpDl8xhJHPr51aAAHc9zU/lh
	HorPka2WxewgobS64haeMnljMaWOTIQA44VAfT9GuJumiHz2VM4MAvfY0OBcayFi0rGn/PRRZTa
	2JIvht3n/vosjb1ceKpyK+pkgSina721hYovnQ2bhw0zcaoIv/8OI6R93fzhdqkbAnALRQZt/Me
	h
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr48079935e9.32.1797960503051;
        Tue, 22 Dec 2026 09:28:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm302942475e9.3.2026.12.22.09.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:28:22 -0800 (PST)
Date: Tue, 22 Dec 2026 18:28:21 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 27/27] selftests/landlock: Use EXPECT for checks that
 later steps do not need
Message-ID: <20261222.e3009204bd4e@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-27-c52f23f7ce33@gmail.com>
 <20261204.eeMug8mohJah@digikod.net>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.eeMug8mohJah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:21PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:13PM +0100, Günther Noack wrote:
> > @@ -7047,13 +7047,13 @@ TEST_F_FORK(layout2_overlay, same_content_different_file)
> >  	 * through the merge point is still allowed.
> >  	 */
> >  	for_each_path(merge_base_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> >  	}
> >  	for_each_path(merge_base_directories, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> >  	}
> >  	for_each_path(merge_sub_files, path_entry, i) {
> > -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> > +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
> 
> Could you leave the first two O_RDWR loops as ASSERTs? Those opens copy
> up lower files, and the next phase needs the files in the upper layer.
> 
> In test_layering_does_not_break_refer(), the second rename moves the file
> back. It should only run if the first rename succeeded.
> 
> This should be justified in comments (same as for my other reviews).

Done.

–Günther
